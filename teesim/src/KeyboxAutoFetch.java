import android.os.SystemProperties;
import android.util.Base64;
import android.util.Log;

import org.json.JSONObject;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.math.BigInteger;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

/**
 * Standalone Keybox Auto-Fetcher & Cryptographic / Google CRL Validator.
 * Executed via `/system/bin/app_process64` from `teesim_sync` (boot + daily)
 * or `action.sh` with zero external binary dependencies (uses Android's
 * built-in Conscrypt TLS 1.3, X.509 CertificateFactory, XML DOM, and SHA-256).
 *
 * Mirror protocol matches AlwaysStrong (https://evoker.qzz.io/{meta.json,status,key})
 * enhanced with full X.509 expiry checking and Google Attestation CRL verification
 * (https://android.googleapis.com/attestation/status).
 *
 * Exit codes:
 *   0  keybox updated (new valid keybox written)
 *   2  no change (existing keybox is valid and up to date)
 *   3  offline / network unavailable
 *   1  fetch or validation failed (existing keybox preserved)
 */
public final class KeyboxAutoFetch {
    private static final String TAG = "KeyboxAutoFetch";

    private static final String MIRROR_HTTPS = "https://evoker.qzz.io";
    private static final String MIRROR_HTTP = "http://evoker.qzz.io";
    private static final String GOOGLE_CRL_URL = "https://android.googleapis.com/attestation/status";
    private static final String USER_AGENT = "AlwaysStrong/1.0";

    private static final String TEESIM_KEYBOX = "/data/system/teesim/keybox.xml";
    private static final String SETTINGS_KEYBOX = "/data/system/keybox.xml";
    private static final String APP_FILES_KEYBOX = "/data/user_de/0/com.android.settings/files/keybox.xml";
    private static final String TMP_KEYBOX = "/data/local/tmp/keybox.xml";

    private static final String PROP_MASTER = "persist.sys.spoof.master";
    private static final String PROP_LEGACY_MASTER = "persist.sys.spoof.pif_master";
    private static final String PROP_AUTO_KEYBOX = "persist.sys.spoof.auto_keybox";
    private static final String PROP_KEYBOX_CLEARED = "persist.sys.spoof.keybox_cleared";
    private static final String PROP_KEYBOX_SOURCE = "persist.sys.spoof.keybox_source";
    private static final String PROP_KEYBOX_NAME = "persist.sys.spoof.keybox_name";
    private static final String PROP_KEYBOX_STATUS = "persist.sys.spoof.keybox_status";
    private static final String PROP_KEYBOX_CHECKED = "persist.sys.spoof.keybox_checked";
    private static final String PROP_KEYBOX_SERVER_STATUS = "persist.sys.spoof.keybox_srv_status";

    private static final class ValidationResult {
        boolean structureOk;
        boolean hasEcKey;
        boolean hasRsaKey;
        boolean expired;
        boolean notYetValid;
        boolean crlChecked;
        boolean revoked;
        int certCount;
        String deviceId = "";
        String earliestExpiry = "";
        String revokedDetail = "";
        String error = "";
        List<String> serials = new ArrayList<>();

        boolean isValidForUse() {
            return structureOk && hasEcKey && certCount > 0 && !expired && !notYetValid && !revoked;
        }

        String statusCode() {
            if (!structureOk || !hasEcKey || certCount == 0) return "invalid";
            if (revoked) return "revoked";
            if (expired || notYetValid) return "expired";
            return crlChecked ? "valid" : "unverified";
        }

        String summaryLine() {
            StringBuilder sb = new StringBuilder();
            sb.append(statusCode().toUpperCase(Locale.US));
            sb.append(" (certs=").append(certCount);
            if (!earliestExpiry.isEmpty()) sb.append(", exp=").append(earliestExpiry);
            if (crlChecked) {
                sb.append(revoked ? ", CRL=" + revokedDetail : ", CRL=0 revoked");
            } else {
                sb.append(", CRL=offline");
            }
            if (!error.isEmpty()) sb.append(", err=").append(error);
            sb.append(")");
            return sb.toString();
        }
    }

    public static void main(String[] args) {
        String mode = (args != null && args.length > 0) ? args[0] : "--auto";
        int rc;
        try {
            if ("--check".equals(mode)) {
                rc = runCheck();
            } else if ("--fetch".equals(mode)) {
                rc = runFetch(true);
            } else if ("--auto".equals(mode)) {
                rc = runAuto();
            } else {
                System.out.println("Usage: KeyboxAutoFetch [--auto | --fetch | --check]");
                rc = 0;
            }
        } catch (Throwable t) {
            Log.e(TAG, "Unhandled error in mode " + mode + ": " + t.getMessage(), t);
            System.err.println("KeyboxAutoFetch error: " + t.getMessage());
            rc = 1;
        }
        System.exit(rc);
    }

    private static boolean isMasterEnabled() {
        return SystemProperties.getBoolean(PROP_MASTER, true)
                || SystemProperties.getBoolean(PROP_LEGACY_MASTER, false);
    }

    private static boolean isAutoKeyboxEnabled() {
        return SystemProperties.getBoolean(PROP_AUTO_KEYBOX, true);
    }

    private static void setPropSafe(String key, String val) {
        try {
            String safe = (val != null) ? val : "";
            if (safe.length() > 90) safe = safe.substring(0, 90);
            SystemProperties.set(key, safe);
        } catch (Throwable ignored) {}
    }

    private static int runCheck() {
        byte[] current = readActiveKeyboxBytes();
        if (current == null || current.length == 0) {
            System.out.println("Keybox: none installed (using device hardware TEE)");
            setPropSafe(PROP_KEYBOX_STATUS, "none");
            return 2;
        }
        Map<String, String> crl = fetchGoogleCrl(12000);
        ValidationResult res = validateKeybox(current, crl);
        setPropSafe(PROP_KEYBOX_STATUS, res.statusCode());
        if (crl != null) {
            setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
        }
        String name = SystemProperties.get(PROP_KEYBOX_NAME, "");
        String src = SystemProperties.get(PROP_KEYBOX_SOURCE, "unknown");
        System.out.println("Keybox: " + (name.isEmpty() ? res.deviceId : name)
                + " [source=" + src + "] -> " + res.summaryLine());
        return res.isValidForUse() ? 0 : 1;
    }

    private static int runAuto() {
        if (!isMasterEnabled()) {
            Log.i(TAG, "Master spoof switch disabled; skipping auto keybox check.");
            return 2;
        }
        if (!isAutoKeyboxEnabled()) {
            Log.i(TAG, "Auto-fetch keybox disabled; skipping.");
            return 2;
        }
        if ("1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
            Log.i(TAG, "Keybox explicitly cleared by user; skipping auto-fetch.");
            return 2;
        }

        // Wait briefly for network readiness (important right after boot_completed)
        Map<String, String> crl = null;
        for (int attempt = 0; attempt < 6; attempt++) {
            crl = fetchGoogleCrl(12000);
            if (crl != null) break;
            if (attempt < 5) {
                try { Thread.sleep(10000); } catch (InterruptedException ignored) { break; }
            }
        }
        if (crl == null) {
            Log.w(TAG, "Network/Google CRL unreachable; deferring auto keybox check.");
            return 3;
        }

        long nowSec = System.currentTimeMillis() / 1000L;
        byte[] currentBytes = readActiveKeyboxBytes();
        String currentSource = SystemProperties.get(PROP_KEYBOX_SOURCE, "");
        ValidationResult currentVal = null;

        if (currentBytes != null && currentBytes.length > 0) {
            currentVal = validateKeybox(currentBytes, crl);
            setPropSafe(PROP_KEYBOX_STATUS, currentVal.statusCode());
            setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(nowSec));
            Log.i(TAG, "Current keybox check [" + (currentSource.isEmpty() ? "unset" : currentSource)
                    + "]: " + currentVal.summaryLine());

            if (currentVal.isValidForUse()) {
                // Never overwrite a valid manually-imported custom keybox!
                if ("custom".equalsIgnoreCase(currentSource)) {
                    Log.i(TAG, "Custom keybox is valid and unrevoked; preserving user keybox.");
                    return 2;
                }

                // For auto-managed (or unset) valid keybox, check lightweight meta.json for mirror rotation
                JSONObject meta = fetchMirrorMeta();
                String serverStatus = fetchMirrorStatus();
                if (serverStatus != null && !serverStatus.isEmpty()) {
                    setPropSafe(PROP_KEYBOX_SERVER_STATUS, serverStatus);
                }
                if (meta != null) {
                    String remoteHash = meta.optString("sha256_xml", "").trim().toLowerCase(Locale.US);
                    String localHash = sha256Hex(currentBytes);
                    String remoteName = stripXmlExt(meta.optString("filename", ""));
                    if (!remoteHash.isEmpty() && remoteHash.equals(localHash)) {
                        if (!remoteName.isEmpty() && SystemProperties.get(PROP_KEYBOX_NAME, "").isEmpty()) {
                            setPropSafe(PROP_KEYBOX_NAME, remoteName);
                        }
                        if (currentSource.isEmpty()) {
                            setPropSafe(PROP_KEYBOX_SOURCE, "auto");
                        }
                        Log.i(TAG, "Auto keybox already matches mirror (" + remoteName + ") & is VALID.");
                        return 2;
                    }
                    Log.i(TAG, "Mirror rotated to new keybox (" + remoteName + "); fetching & validating...");
                    return fetchAndInstall(meta, serverStatus, crl, currentBytes);
                }
                // Mirror meta unreachable while current keybox is valid -> preserve current
                return 2;
            }
            Log.w(TAG, "Current keybox failed validation (" + currentVal.summaryLine() + "); fetching replacement...");
        } else {
            Log.i(TAG, "No active keybox found; fetching from AlwaysStrong mirror...");
        }

        JSONObject meta = fetchMirrorMeta();
        String serverStatus = fetchMirrorStatus();
        if (serverStatus != null && !serverStatus.isEmpty()) {
            setPropSafe(PROP_KEYBOX_SERVER_STATUS, serverStatus);
        }
        return fetchAndInstall(meta, serverStatus, crl, currentBytes);
    }

    private static int runFetch(boolean force) {
        Map<String, String> crl = fetchGoogleCrl(15000);
        JSONObject meta = fetchMirrorMeta();
        String serverStatus = fetchMirrorStatus();
        if (serverStatus != null && !serverStatus.isEmpty()) {
            setPropSafe(PROP_KEYBOX_SERVER_STATUS, serverStatus);
        }
        byte[] currentBytes = readActiveKeyboxBytes();
        if (meta == null && crl == null) {
            System.err.println("Offline: cannot reach mirror or Google CRL.");
            return 3;
        }
        int rc = fetchAndInstall(meta, serverStatus, crl, force ? null : currentBytes);
        return rc;
    }

    private static int fetchAndInstall(JSONObject meta, String serverStatus,
                                       Map<String, String> crl, byte[] existingBytes) {
        byte[] rawB64 = httpGetBytesWithFallback("/key", 25000);
        if (rawB64 == null || rawB64.length == 0) {
            Log.w(TAG, "Failed downloading /key from mirror.");
            return 3;
        }

        byte[] xmlBytes;
        try {
            String trimmed = new String(rawB64, StandardCharsets.UTF_8).replaceAll("\\s+", "");
            xmlBytes = Base64.decode(trimmed, Base64.DEFAULT);
        } catch (Throwable t) {
            Log.e(TAG, "Base64 decode failed: " + t.getMessage());
            return 1;
        }

        if (xmlBytes == null || xmlBytes.length < 100) {
            Log.e(TAG, "Decoded keybox payload is empty or too short.");
            return 1;
        }

        String downloadedHash = sha256Hex(xmlBytes);
        if (meta != null) {
            String expectedHash = meta.optString("sha256_xml", "").trim().toLowerCase(Locale.US);
            if (!expectedHash.isEmpty() && !expectedHash.equals(downloadedHash)) {
                Log.e(TAG, "SHA-256 mismatch vs meta.json! expected=" + expectedHash + " got=" + downloadedHash);
                return 1;
            }
        }

        ValidationResult val = validateKeybox(xmlBytes, crl);
        Log.i(TAG, "Fetched keybox validation: " + val.summaryLine());
        if (!val.isValidForUse()) {
            Log.w(TAG, "Refusing to install invalid/revoked keybox: " + val.summaryLine());
            return 1;
        }

        if (existingBytes != null && existingBytes.length > 0
                && downloadedHash.equals(sha256Hex(existingBytes))) {
            setPropSafe(PROP_KEYBOX_STATUS, val.statusCode());
            setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
            Log.i(TAG, "Downloaded keybox identical to existing valid keybox.");
            return 2;
        }

        String kbName = (meta != null) ? stripXmlExt(meta.optString("filename", "")) : "";
        if (kbName.isEmpty()) kbName = val.deviceId.isEmpty() ? "evoker-keybox" : val.deviceId;

        if (!installKeyboxAtomically(xmlBytes)) {
            Log.e(TAG, "Failed writing keybox files atomically.");
            return 1;
        }

        setPropSafe(PROP_KEYBOX_CLEARED, "0");
        setPropSafe(PROP_KEYBOX_SOURCE, "auto");
        setPropSafe(PROP_KEYBOX_NAME, kbName);
        setPropSafe(PROP_KEYBOX_STATUS, val.statusCode());
        setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
        if (serverStatus != null && !serverStatus.isEmpty()) {
            setPropSafe(PROP_KEYBOX_SERVER_STATUS, serverStatus);
        }

        Log.i(TAG, "Installed valid keybox '" + kbName + "' (" + xmlBytes.length + " bytes, "
                + val.summaryLine() + ")");
        System.out.println("Updated keybox: " + kbName + " -> " + val.summaryLine());
        return 0;
    }

    private static boolean installKeyboxAtomically(byte[] xmlBytes) {
        try {
            File teeDir = new File("/data/system/teesim");
            if (!teeDir.exists()) teeDir.mkdirs();

            // 1. /data/system/keybox.xml (0640 system:system — readable by Settings & root, blocked for GMS)
            writeAtomic(new File("/data/system/.keybox.xml.tmp"), new File(SETTINGS_KEYBOX), xmlBytes);
            chmodChown(SETTINGS_KEYBOX, "0640", "1000:1000");

            // 2. /data/system/teesim/keybox.xml (0600 root:root — active TEESimulator-RS keybox)
            if (isMasterEnabled()) {
                writeAtomic(new File("/data/system/teesim/.keybox.xml.tmp"), new File(TEESIM_KEYBOX), xmlBytes);
                chmodChown(TEESIM_KEYBOX, "0600", "0:0");
            }

            // 3. Mirror into Settings private files dir so Settings UI sees the exact same file immediately
            File appDir = new File("/data/user_de/0/com.android.settings/files");
            if (appDir.isDirectory()) {
                writeAtomic(new File(appDir, ".keybox.xml.tmp"), new File(APP_FILES_KEYBOX), xmlBytes);
                chmodChown(APP_FILES_KEYBOX, "0600", "1000:1000");
            }

            // 4. Clean up /data/local/tmp/keybox.xml so NativeSpoofHook passes through to TEESimulator-RS
            new File(TMP_KEYBOX).delete();
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "installKeyboxAtomically error: " + t.getMessage());
            return false;
        }
    }

    private static void writeAtomic(File tmp, File dst, byte[] data) throws Exception {
        try (FileOutputStream fos = new FileOutputStream(tmp)) {
            fos.write(data);
            fos.getFD().sync();
        }
        if (!tmp.renameTo(dst)) {
            tmp.delete();
            throw new RuntimeException("rename failed: " + tmp + " -> " + dst);
        }
    }

    private static void chmodChown(String path, String mode, String owner) {
        try {
            int m = Integer.parseInt(mode, 8);
            android.system.Os.chmod(path, m);
        } catch (Throwable ignored) {}
        try {
            String[] parts = owner.split(":");
            int uid = Integer.parseInt(parts[0]);
            int gid = Integer.parseInt(parts[1]);
            android.system.Os.chown(path, uid, gid);
        } catch (Throwable ignored) {}
    }

    private static ValidationResult validateKeybox(byte[] xmlBytes, Map<String, String> crlEntries) {
        ValidationResult res = new ValidationResult();
        res.crlChecked = (crlEntries != null);
        try {
            String head = new String(xmlBytes, 0, Math.min(xmlBytes.length, 4096), StandardCharsets.UTF_8);
            if (!head.contains("Keybox") && !head.contains("AndroidAttestation")) {
                res.error = "missing <Keybox> tag";
                return res;
            }

            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc = db.parse(new ByteArrayInputStream(xmlBytes));
            doc.getDocumentElement().normalize();

            NodeList kbList = doc.getElementsByTagName("Keybox");
            if (kbList.getLength() == 0) {
                res.error = "no <Keybox> element";
                return res;
            }
            Element kbEl = (Element) kbList.item(0);
            String devId = kbEl.getAttribute("DeviceID");
            res.deviceId = (devId != null) ? devId.trim() : "";

            NodeList keyNodes = doc.getElementsByTagName("Key");
            for (int i = 0; i < keyNodes.getLength(); i++) {
                Element keyEl = (Element) keyNodes.item(i);
                String alg = keyEl.getAttribute("algorithm");
                NodeList pks = keyEl.getElementsByTagName("PrivateKey");
                NodeList certs = keyEl.getElementsByTagName("Certificate");
                boolean hasPk = pks.getLength() > 0 && pks.item(0).getTextContent().contains("PRIVATE KEY");
                boolean hasCert = certs.getLength() > 0;
                if (hasPk && hasCert) {
                    if ("ecdsa".equalsIgnoreCase(alg)) res.hasEcKey = true;
                    else if ("rsa".equalsIgnoreCase(alg)) res.hasRsaKey = true;
                }
            }

            NodeList certNodes = doc.getElementsByTagName("Certificate");
            if (certNodes.getLength() == 0) {
                res.error = "no <Certificate> elements";
                return res;
            }

            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            Date now = new Date();
            Date earliestNotAfter = null;

            for (int i = 0; i < certNodes.getLength(); i++) {
                String pem = certNodes.item(i).getTextContent().trim();
                if (!pem.contains("-----BEGIN CERTIFICATE-----")) continue;
                X509Certificate cert = (X509Certificate) cf.generateCertificate(
                        new ByteArrayInputStream(pem.getBytes(StandardCharsets.UTF_8)));
                res.certCount++;

                Date notBefore = cert.getNotBefore();
                Date notAfter = cert.getNotAfter();
                if (notAfter != null) {
                    if (earliestNotAfter == null || notAfter.before(earliestNotAfter)) {
                        earliestNotAfter = notAfter;
                    }
                    if (now.after(notAfter)) {
                        res.expired = true;
                    }
                }
                if (notBefore != null && now.before(notBefore)) {
                    res.notYetValid = true;
                }

                BigInteger serial = cert.getSerialNumber();
                String hex = serial.toString(16).toLowerCase(Locale.US);
                res.serials.add(hex);

                if (crlEntries != null && !res.revoked) {
                    String status = crlEntries.get(hex);
                    if (status == null && (hex.length() % 2 == 1)) {
                        status = crlEntries.get("0" + hex);
                    }
                    if (status != null) {
                        res.revoked = true;
                        res.revokedDetail = status + " (serial=" + hex + ")";
                    }
                }
            }

            if (earliestNotAfter != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd", Locale.US);
                sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
                res.earliestExpiry = sdf.format(earliestNotAfter);
            }

            res.structureOk = (res.certCount > 0 && res.hasEcKey);
            if (!res.hasEcKey) {
                res.error = "missing ECDSA key/chain";
            }
        } catch (Throwable t) {
            res.structureOk = false;
            res.error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
        }
        return res;
    }

    private static Map<String, String> fetchGoogleCrl(int timeoutMs) {
        byte[] data = httpGetBytes(GOOGLE_CRL_URL, timeoutMs);
        if (data == null || data.length == 0) return null;
        try {
            JSONObject root = new JSONObject(new String(data, StandardCharsets.UTF_8));
            JSONObject entries = root.optJSONObject("entries");
            if (entries == null) return null;
            Map<String, String> map = new HashMap<>();
            Iterator<String> it = entries.keys();
            while (it.hasNext()) {
                String serial = it.next();
                JSONObject info = entries.optJSONObject(serial);
                String st = (info != null) ? info.optString("status", "REVOKED") : "REVOKED";
                String reason = (info != null) ? info.optString("reason", "") : "";
                String norm = serial.trim().toLowerCase(Locale.US);
                String detail = reason.isEmpty() ? st : (st + ":" + reason);
                map.put(norm, detail);
                String stripped = norm.replaceFirst("^0+(?!$)", "");
                if (!stripped.equals(norm)) {
                    map.put(stripped, detail);
                }
            }
            return map;
        } catch (Throwable t) {
            Log.w(TAG, "Failed parsing Google CRL: " + t.getMessage());
            return null;
        }
    }

    private static JSONObject fetchMirrorMeta() {
        byte[] data = httpGetBytesWithFallback("/meta.json", 12000);
        if (data == null || data.length == 0) return null;
        try {
            return new JSONObject(new String(data, StandardCharsets.UTF_8));
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String fetchMirrorStatus() {
        byte[] data = httpGetBytesWithFallback("/status", 10000);
        if (data == null || data.length == 0) return null;
        String s = new String(data, StandardCharsets.UTF_8).replace("\r", "").replace("\n", "").trim();
        if (s.isEmpty() || s.length() > 64 || s.contains("<") || s.contains(">") || s.contains("{")) {
            return null;
        }
        return s;
    }

    private static byte[] httpGetBytesWithFallback(String path, int timeoutMs) {
        byte[] data = httpGetBytes(MIRROR_HTTPS + path, timeoutMs);
        if (data != null && data.length > 0) return data;
        return httpGetBytes(MIRROR_HTTP + path, timeoutMs);
    }

    private static byte[] httpGetBytes(String urlStr, int timeoutMs) {
        HttpURLConnection conn = null;
        try {
            URL url = new URL(urlStr);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(timeoutMs);
            conn.setReadTimeout(timeoutMs);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", USER_AGENT);
            conn.setRequestProperty("Accept", "*/*");
            conn.setRequestProperty("Cache-Control", "no-cache");
            int code = conn.getResponseCode();
            if (code != 200) return null;
            try (InputStream is = conn.getInputStream();
                 ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                byte[] buf = new byte[8192];
                int total = 0;
                int n;
                while ((n = is.read(buf)) != -1) {
                    baos.write(buf, 0, n);
                    total += n;
                    if (total > 4 * 1024 * 1024) break;
                }
                return baos.toByteArray();
            }
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (conn != null) conn.disconnect();
        }
    }

    private static byte[] readActiveKeyboxBytes() {
        String[] paths = { TEESIM_KEYBOX, SETTINGS_KEYBOX, APP_FILES_KEYBOX };
        for (String p : paths) {
            File f = new File(p);
            if (f.isFile() && f.length() > 0 && f.canRead()) {
                try (FileInputStream fis = new FileInputStream(f);
                     ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                    byte[] buf = new byte[4096];
                    int n;
                    while ((n = fis.read(buf)) != -1) baos.write(buf, 0, n);
                    return baos.toByteArray();
                } catch (Throwable ignored) {}
            }
        }
        return null;
    }

    private static String sha256Hex(byte[] data) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] dig = md.digest(data);
            StringBuilder sb = new StringBuilder(dig.length * 2);
            for (byte b : dig) {
                sb.append(Character.forDigit((b >> 4) & 0xF, 16));
                sb.append(Character.forDigit(b & 0xF, 16));
            }
            return sb.toString();
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static String stripXmlExt(String name) {
        if (name == null) return "";
        name = name.trim();
        if (name.toLowerCase(Locale.US).endsWith(".xml")) {
            return name.substring(0, name.length() - 4);
        }
        return name;
    }
}
