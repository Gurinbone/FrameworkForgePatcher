package com.android.server.spoof;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.os.Binder;
import android.os.Build;
import android.os.Parcel;
import android.os.SystemProperties;
import android.provider.Settings;
import android.system.Os;
import android.util.Base64;
import android.util.Log;

import com.android.internal.org.bouncycastle.asn1.ASN1Boolean;
import com.android.internal.org.bouncycastle.asn1.ASN1Encodable;
import com.android.internal.org.bouncycastle.asn1.ASN1EncodableVector;
import com.android.internal.org.bouncycastle.asn1.ASN1Enumerated;
import com.android.internal.org.bouncycastle.asn1.ASN1InputStream;
import com.android.internal.org.bouncycastle.asn1.ASN1Integer;
import com.android.internal.org.bouncycastle.asn1.ASN1ObjectIdentifier;
import com.android.internal.org.bouncycastle.asn1.ASN1OctetString;
import com.android.internal.org.bouncycastle.asn1.ASN1Primitive;
import com.android.internal.org.bouncycastle.asn1.ASN1Sequence;
import com.android.internal.org.bouncycastle.asn1.ASN1TaggedObject;
import com.android.internal.org.bouncycastle.asn1.DERNull;
import com.android.internal.org.bouncycastle.asn1.DEROctetString;
import com.android.internal.org.bouncycastle.asn1.DERSequence;
import com.android.internal.org.bouncycastle.asn1.DERSet;
import com.android.internal.org.bouncycastle.asn1.DERTaggedObject;
import com.android.internal.org.bouncycastle.asn1.pkcs.PKCSObjectIdentifiers;
import com.android.internal.org.bouncycastle.asn1.pkcs.PrivateKeyInfo;
import com.android.internal.org.bouncycastle.asn1.pkcs.RSAPrivateKey;
import com.android.internal.org.bouncycastle.asn1.sec.ECPrivateKey;
import com.android.internal.org.bouncycastle.asn1.x500.X500Name;
import com.android.internal.org.bouncycastle.asn1.x509.AlgorithmIdentifier;
import com.android.internal.org.bouncycastle.asn1.x509.Extension;
import com.android.internal.org.bouncycastle.asn1.x509.KeyUsage;
import com.android.internal.org.bouncycastle.asn1.x509.SubjectPublicKeyInfo;
import com.android.internal.org.bouncycastle.asn1.x9.X9ObjectIdentifiers;
import com.android.internal.org.bouncycastle.cert.X509CertificateHolder;
import com.android.internal.org.bouncycastle.cert.X509v3CertificateBuilder;
import com.android.internal.org.bouncycastle.operator.ContentSigner;
import com.android.internal.org.bouncycastle.operator.jcajce.JcaContentSignerBuilder;

import com.android.server.am.ActivityManagerService;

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
import java.lang.reflect.Field;
import java.math.BigInteger;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.SecureRandom;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.PKCS8EncodedKeySpec;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TimeZone;
import java.util.TreeMap;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

/**
 * In-SystemServer Keybox Vault, Hardware Attestation Leaf Signer, and Auto-Fetch Scheduler.
 *
 * Runs entirely inside `system_server` (services.jar, UID 1000) with ZERO external daemons,
 * ZERO init RC scripts, ZERO SELinux CIL rules, ZERO root requirement, and ZERO ptrace/inject:
 * - `/data/system/keybox.xml` stays locked 0600 system:system (private keys NEVER leave system_server).
 * - `framework.jar` (KeyStore2 / KeyStoreSecurityLevel) transacts with ActivityManagerService
 *   using custom Binder code `0x5f4b4256` ('_KBV') to sign leaf attestation certificates.
 * - `Settings.apk` (UID 1000) manages keybox import/clear/fetch/CRL verification via the same Vault.
 * - Boot + daily (24h) validation & AlwaysStrong mirror auto-fetch runs cleanly inside system_server.
 */
public final class KeyboxVaultService {
    private static final String TAG = "KeyboxVault";

    public static final int TRANSACT_CODE = 0x5f4b4256; // '_KBV'
    public static final String DESCRIPTOR = "android.security.spoof.IKeyboxVault";

    public static final int OP_SIGN_ATTESTATION = 1;
    public static final int OP_GET_CACHED_CHAIN = 2;
    public static final int OP_SET_KEYBOX = 3;
    public static final int OP_CLEAR_KEYBOX = 4;
    public static final int OP_GET_KEYBOX_INFO = 5;
    public static final int OP_TRIGGER_KEYBOX_FETCH = 6;
    public static final int OP_VERIFY_CURRENT_KEYBOX = 7;

    private static final String KEYBOX_PATH = "/data/system/keybox.xml";
    private static final String KEYBOX_TMP_PATH = "/data/system/.keybox.xml.tmp";
    private static final String LEGACY_TMP_KEYBOX = "/data/local/tmp/keybox.xml";
    private static final String SETTINGS_GLOBAL_APPS_KEY = "sys_spoof_apps_json";

    private static final String PROP_MASTER = "persist.sys.spoof.master";
    private static final String PROP_LEGACY_MASTER = "persist.sys.spoof.pif_master";
    private static final String PROP_AUTO_KEYBOX = "persist.sys.spoof.auto_keybox";
    private static final String PROP_TEE_ALL_APPS = "persist.sys.spoof.tee_all_apps";
    private static final String PROP_KEYBOX_CLEARED = "persist.sys.spoof.keybox_cleared";
    private static final String PROP_KEYBOX_SOURCE = "persist.sys.spoof.keybox_source";
    private static final String PROP_KEYBOX_NAME = "persist.sys.spoof.keybox_name";
    private static final String PROP_KEYBOX_STATUS = "persist.sys.spoof.keybox_status";
    private static final String PROP_KEYBOX_CHECKED = "persist.sys.spoof.keybox_checked";
    private static final String PROP_KEYBOX_SRV_STATUS = "persist.sys.spoof.keybox_srv_status";
    private static final String PROP_SPOOF_PATCH = "persist.sys.spoof.patch";

    private static final String MIRROR_HTTPS = "https://evoker.qzz.io";
    private static final String MIRROR_HTTP = "http://evoker.qzz.io";
    private static final String GOOGLE_CRL_URL = "https://android.googleapis.com/attestation/status";
    private static final String USER_AGENT = "AlwaysStrong/1.0";

    private static final ASN1ObjectIdentifier OID_KEY_ATTESTATION =
            new ASN1ObjectIdentifier("1.3.6.1.4.1.11129.2.1.17");
    private static final ASN1ObjectIdentifier OID_KEY_USAGE =
            new ASN1ObjectIdentifier("2.5.29.15");

    // KeyMint Algorithm constants (android.hardware.security.keymint.Algorithm)
    private static final int KM_ALG_RSA = 1;
    private static final int KM_ALG_EC = 3;

    // Core always-attested packages
    private static final Set<String> CORE_TARGET_PKGS = new HashSet<>(Arrays.asList(
            "com.google.android.gms",
            "com.android.vending",
            "com.google.android.gsf",
            "io.github.vvb2060.keyattestation"
    ));

    private static final Object LOCK = new Object();
    private static final SecureRandom RNG = new SecureRandom();

    private static volatile ActivityManagerService sAms;
    private static volatile Context sContext;
    private static volatile boolean sBootScheduled = false;
    private static ScheduledExecutorService sScheduler;
    private static int sBootOfflineRetries = 0;

    // Parsed keybox cache (lives solely in system_server memory)
    private static ParsedKeybox sParsedKeybox;
    private static long sKeyboxMtime = -1L;

    // Cached configured apps JSON (avoids re-parsing Settings.Global on every attestation check)
    private static volatile String sCachedAppsRaw = null;
    private static volatile JSONObject sCachedAppsJson = null;

    // Bounded LRU cache: "uid:alias" -> [leafDer, caChainDer]
    private static final int MAX_CHAIN_CACHE = 256;
    private static final Map<String, byte[][]> sChainCache = new LinkedHashMap<String, byte[][]>(64, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, byte[][]> eldest) {
            return size() > MAX_CHAIN_CACHE;
        }
    };

    private static final class KeyMaterial {
        PrivateKey privateKey;
        boolean isEc;
        X509CertificateHolder issuerHolder;
        Date issuerNotBefore;
        Date issuerNotAfter;
        byte[] caChainConcatDer;
        int certCount;
    }

    private static final class ParsedKeybox {
        String deviceId = "";
        KeyMaterial ecKey;
        KeyMaterial rsaKey;
        int totalCertCount;
        String earliestExpiry = "";
        byte[] rawXml;
    }

    private static final class ValidationResult {
        boolean structureOk;
        boolean hasEcKey;
        boolean expired;
        boolean notYetValid;
        boolean crlChecked;
        boolean revoked;
        int certCount;
        String deviceId = "";
        String earliestExpiry = "";
        String revokedDetail = "";
        String error = "";

        boolean isValidForUse() {
            return structureOk && hasEcKey && certCount > 0 && !expired && !notYetValid && !revoked;
        }

        String statusCode() {
            if (!structureOk || !hasEcKey || certCount == 0) return "invalid";
            if (revoked) return "revoked";
            if (expired || notYetValid) return "expired";
            return crlChecked ? "valid" : "unverified";
        }
    }

    private KeyboxVaultService() {}

    /**
     * Hooked at the end of ActivityManagerService.finishBooting().
     * Initializes Vault permissions and schedules boot + daily (24h) keybox validation/auto-fetch.
     */
    public static void onBootCompleted(ActivityManagerService ams) {
        captureAms(ams);
        synchronized (LOCK) {
            if (sBootScheduled) return;
            sBootScheduled = true;
        }
        Log.i(TAG, "SystemServer KeyboxVault initialized (rootless in-framework mode).");

        // Ensure existing keybox.xml is locked 0600 system:system and warmed into memory
        try {
            File f = new File(KEYBOX_PATH);
            if (f.isFile() && f.length() > 0) {
                try { Os.chmod(KEYBOX_PATH, 0600); } catch (Throwable ignored) {}
                getOrLoadKeybox();
            }
            new File(LEGACY_TMP_KEYBOX).delete();
        } catch (Throwable t) {
            Log.w(TAG, "Initial keybox warm-up warning: " + t.getMessage());
        }

        try {
            sScheduler = Executors.newSingleThreadScheduledExecutor(r -> {
                Thread t = new Thread(r, "KeyboxVaultScheduler");
                t.setDaemon(true);
                return t;
            });
            // Run first validation/auto-fetch 20s after boot_completed so Wi-Fi/DNS settle
            sScheduler.schedule(KeyboxVaultService::runScheduledAutoCheck, 20, TimeUnit.SECONDS);
        } catch (Throwable t) {
            Log.e(TAG, "Failed starting boot/daily scheduler: " + t.getMessage());
        }
    }

    private static void runScheduledAutoCheck() {
        long nextDelaySec = 24L * 3600L; // Daily (24 hours)
        try {
            if (isMasterEnabled() && isAutoKeyboxEnabled()
                    && !"1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
                JSONObject report = performAutoOrManualFetch(false);
                String result = report.optString("result", "");
                if ("offline".equals(result) && sBootOfflineRetries < 3) {
                    sBootOfflineRetries++;
                    nextDelaySec = 300L; // 5-minute backoff on offline boot (max 3 retries)
                    Log.w(TAG, "Boot check offline (retry " + sBootOfflineRetries + "/3 in 5m).");
                } else {
                    sBootOfflineRetries = 3;
                    if ("updated".equals(result)) {
                        Log.i(TAG, "Auto-fetched & verified new keybox: " + report.optString("name"));
                        forceStopIntegrityTargets();
                    } else {
                        Log.i(TAG, "Scheduled keybox check result=" + result
                                + " status=" + report.optString("status"));
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Scheduled auto-check error: " + t.getMessage());
        } finally {
            ScheduledExecutorService sched = sScheduler;
            if (sched != null && !sched.isShutdown()) {
                sched.schedule(KeyboxVaultService::runScheduledAutoCheck, nextDelaySec, TimeUnit.SECONDS);
            }
        }
    }

    /**
     * Hooked at the top of ActivityManagerService.onTransact() for code == TRANSACT_CODE ('_KBV').
     */
    public static boolean handleTransact(ActivityManagerService ams, Parcel data, Parcel reply) {
        captureAms(ams);
        try {
            data.enforceInterface(DESCRIPTOR);
            int op = data.readInt();
            int callingUid = Binder.getCallingUid();

            switch (op) {
                case OP_SIGN_ATTESTATION:
                    handleSignAttestation(callingUid, data, reply);
                    return true;
                case OP_GET_CACHED_CHAIN:
                    handleGetCachedChain(callingUid, data, reply);
                    return true;
                case OP_SET_KEYBOX:
                    enforceSystemUid(callingUid);
                    handleSetKeybox(data, reply);
                    return true;
                case OP_CLEAR_KEYBOX:
                    enforceSystemUid(callingUid);
                    handleClearKeybox(reply);
                    return true;
                case OP_GET_KEYBOX_INFO:
                    enforceSystemUid(callingUid);
                    handleGetKeyboxInfo(reply);
                    return true;
                case OP_TRIGGER_KEYBOX_FETCH:
                    enforceSystemUid(callingUid);
                    handleTriggerFetch(data, reply);
                    return true;
                case OP_VERIFY_CURRENT_KEYBOX:
                    enforceSystemUid(callingUid);
                    handleVerifyCurrent(reply);
                    return true;
                default:
                    reply.writeNoException();
                    reply.writeInt(-1);
                    return true;
            }
        } catch (SecurityException se) {
            reply.writeException(se);
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "handleTransact error: " + t.getMessage(), t);
            reply.writeNoException();
            reply.writeInt(-2);
            return true;
        }
    }

    private static void enforceSystemUid(int uid) {
        if (uid != 1000 && uid != 0) {
            throw new SecurityException("KeyboxVault admin op denied for uid=" + uid);
        }
    }

    private static void captureAms(ActivityManagerService ams) {
        if (ams == null) return;
        if (sAms == null) sAms = ams;
        if (sContext == null) {
            try {
                Field f = ActivityManagerService.class.getDeclaredField("mContext");
                f.setAccessible(true);
                Object ctx = f.get(ams);
                if (ctx instanceof Context) {
                    sContext = (Context) ctx;
                }
            } catch (Throwable ignored) {}
        }
    }

    // =========================================================================
    // OP 1 & OP 2: HARDWARE ATTESTATION LEAF SIGNING & CHAIN CACHE
    // =========================================================================

    private static void handleSignAttestation(int callingUid, Parcel data, Parcel reply) {
        String alias = data.readString();
        byte[] origLeafDer = data.createByteArray();
        byte[] fallbackPubKeyDer = data.createByteArray();
        byte[] challenge = data.createByteArray();
        int algorithm = data.readInt();
        int keySize = data.readInt();
        int ecCurve = data.readInt();
        int[] purposes = data.createIntArray();
        int[] digests = data.createIntArray();
        int[] paddings = data.createIntArray();
        int[] blockModes = data.createIntArray();
        boolean noAuthRequired = data.readInt() != 0;
        int requestedSecLevel = data.readInt();

        final long token = Binder.clearCallingIdentity();
        try {
            if (!isMasterEnabled() || "1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
                reply.writeNoException();
                reply.writeInt(1); // passthrough
                return;
            }

            if (!isUidEligibleForAttestation(callingUid)) {
                reply.writeNoException();
                reply.writeInt(1); // passthrough
                return;
            }

            ParsedKeybox kb = getOrLoadKeybox();
            if (kb == null || (kb.ecKey == null && kb.rsaKey == null)) {
                reply.writeNoException();
                reply.writeInt(1); // no keybox -> passthrough to real hardware TEE
                return;
            }

            boolean wantRsa = (algorithm == KM_ALG_RSA);
            KeyMaterial signerMat = wantRsa
                    ? (kb.rsaKey != null ? kb.rsaKey : kb.ecKey)
                    : (kb.ecKey != null ? kb.ecKey : kb.rsaKey);
            if (signerMat == null || signerMat.privateKey == null || signerMat.issuerHolder == null) {
                reply.writeNoException();
                reply.writeInt(1);
                return;
            }

            byte[] forgedLeaf = null;
            if (origLeafDer != null && origLeafDer.length > 0) {
                forgedLeaf = resignLeafHack(origLeafDer, signerMat, challenge, requestedSecLevel);
            }
            if (forgedLeaf == null && fallbackPubKeyDer != null && fallbackPubKeyDer.length > 0) {
                forgedLeaf = buildSyntheticLeaf(callingUid, fallbackPubKeyDer, signerMat, challenge,
                        algorithm, keySize, ecCurve, purposes, digests, paddings, blockModes,
                        noAuthRequired, requestedSecLevel);
            }

            if (forgedLeaf == null) {
                reply.writeNoException();
                reply.writeInt(1);
                return;
            }

            if (alias != null && !alias.isEmpty()) {
                String cacheKey = callingUid + ":" + alias;
                synchronized (sChainCache) {
                    sChainCache.put(cacheKey, new byte[][] { forgedLeaf, signerMat.caChainConcatDer });
                }
            }

            Log.i(TAG, "Attested uid=" + callingUid + " alg=" + (wantRsa ? "RSA" : "EC")
                    + " mode=" + (origLeafDer != null ? "leaf-hack" : "synthetic")
                    + " certs=" + (signerMat.certCount + 1));

            reply.writeNoException();
            reply.writeInt(0); // success
            reply.writeByteArray(forgedLeaf);
            reply.writeByteArray(signerMat.caChainConcatDer);
        } catch (Throwable t) {
            Log.e(TAG, "handleSignAttestation failed for uid=" + callingUid + ": " + t.getMessage(), t);
            reply.writeNoException();
            reply.writeInt(1);
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void handleGetCachedChain(int callingUid, Parcel data, Parcel reply) {
        String alias = data.readString();
        if (alias == null || alias.isEmpty() || !isMasterEnabled()
                || "1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
            reply.writeNoException();
            reply.writeInt(1);
            return;
        }
        byte[][] cached;
        synchronized (sChainCache) {
            cached = sChainCache.get(callingUid + ":" + alias);
        }
        if (cached != null && cached.length == 2 && cached[0] != null && cached[1] != null) {
            reply.writeNoException();
            reply.writeInt(0);
            reply.writeByteArray(cached[0]);
            reply.writeByteArray(cached[1]);
        } else {
            reply.writeNoException();
            reply.writeInt(1);
        }
    }

    /**
     * Leaf-Hack mode:
     * Preserves the REAL hardware TEE public key & softwareEnforced (including exact
     * attestationApplicationId + attestationChallenge), patches teeEnforced RootOfTrust to
     * VERIFIED/deviceLocked=true + active security patch levels, and re-signs with keybox.xml.
     */
    private static byte[] resignLeafHack(byte[] origLeafDer, KeyMaterial signer,
                                         byte[] challenge, int requestedSecLevel) {
        try {
            X509CertificateHolder origHolder = new X509CertificateHolder(origLeafDer);
            Extension origAttestExt = origHolder.getExtension(OID_KEY_ATTESTATION);
            if (origAttestExt == null) {
                return null;
            }

            ASN1Sequence origKeyDesc = ASN1Sequence.getInstance(origAttestExt.getParsedValue());
            if (origKeyDesc.size() < 8) {
                return null;
            }

            ASN1Integer attestVer = ASN1Integer.getInstance(origKeyDesc.getObjectAt(0));
            ASN1Enumerated origAttestSec = ASN1Enumerated.getInstance(origKeyDesc.getObjectAt(1));
            ASN1Integer kmVer = ASN1Integer.getInstance(origKeyDesc.getObjectAt(2));
            ASN1Enumerated origKmSec = ASN1Enumerated.getInstance(origKeyDesc.getObjectAt(3));
            ASN1OctetString origChallenge = ASN1OctetString.getInstance(origKeyDesc.getObjectAt(4));
            ASN1OctetString origUniqueId = ASN1OctetString.getInstance(origKeyDesc.getObjectAt(5));
            ASN1Sequence swEnforced = ASN1Sequence.getInstance(origKeyDesc.getObjectAt(6));
            ASN1Sequence teeEnforced = ASN1Sequence.getInstance(origKeyDesc.getObjectAt(7));

            // Keep TEE(1) or StrongBox(2), never Software(0)
            int secLvl = origAttestSec.intValueExact();
            if (secLvl < 1) secLvl = (requestedSecLevel == 2) ? 2 : 1;
            int kmSecLvl = origKmSec.intValueExact();
            if (kmSecLvl < 1) kmSecLvl = secLvl;

            ASN1Sequence patchedTee = patchHardwareEnforced(teeEnforced);

            ASN1EncodableVector newDescVec = new ASN1EncodableVector();
            newDescVec.add(attestVer);
            newDescVec.add(new ASN1Enumerated(secLvl));
            newDescVec.add(kmVer);
            newDescVec.add(new ASN1Enumerated(kmSecLvl));
            newDescVec.add(challenge != null ? new DEROctetString(challenge) : origChallenge);
            newDescVec.add(origUniqueId);
            newDescVec.add(swEnforced);
            newDescVec.add(patchedTee);
            DERSequence newKeyDesc = new DERSequence(newDescVec);

            // Preserve original serial (>0), subject, public key, and clamp validity within issuer cert
            BigInteger serial = origHolder.getSerialNumber();
            if (serial == null || serial.signum() <= 0) {
                serial = BigInteger.ONE;
            }
            Date now = new Date();
            Date notBefore = origHolder.getNotBefore();
            if (notBefore == null) notBefore = new Date(now.getTime() - 60_000L);
            if (signer.issuerNotBefore != null && notBefore.before(signer.issuerNotBefore)) {
                notBefore = signer.issuerNotBefore;
            }
            Date notAfter = origHolder.getNotAfter();
            if (notAfter == null || notAfter.before(now)) {
                notAfter = new Date(now.getTime() + 365L * 86400_000L);
            }
            if (signer.issuerNotAfter != null && notAfter.after(signer.issuerNotAfter)) {
                notAfter = signer.issuerNotAfter;
            }
            if (notAfter.before(notBefore)) {
                notBefore = signer.issuerNotBefore != null ? signer.issuerNotBefore : now;
                notAfter = signer.issuerNotAfter != null ? signer.issuerNotAfter : new Date(now.getTime() + 86400_000L);
            }

            X500Name issuerDn = signer.issuerHolder.getSubject();
            X500Name subjectDn = origHolder.getSubject();
            if (subjectDn == null) subjectDn = new X500Name("CN=Android Keystore Key");
            SubjectPublicKeyInfo spki = origHolder.getSubjectPublicKeyInfo();

            X509v3CertificateBuilder builder = new X509v3CertificateBuilder(
                    issuerDn, serial, notBefore, notAfter, subjectDn, spki);

            Extension origKu = origHolder.getExtension(OID_KEY_USAGE);
            if (origKu != null) {
                builder.addExtension(origKu);
            } else {
                builder.addExtension(Extension.keyUsage, true, new KeyUsage(KeyUsage.digitalSignature));
            }
            builder.addExtension(OID_KEY_ATTESTATION, false, newKeyDesc);

            String sigAlg = signer.isEc ? "SHA256withECDSA" : "SHA256withRSA";
            ContentSigner contentSigner = new JcaContentSignerBuilder(sigAlg).build(signer.privateKey);
            return builder.build(contentSigner).getEncoded();
        } catch (Throwable t) {
            Log.w(TAG, "resignLeafHack failed: " + t.getMessage());
            return null;
        }
    }

    /**
     * Rebuilds hardwareEnforced AuthorizationList in strictly ascending canonical DER tag order,
     * replacing RootOfTrust (704) with VERIFIED/deviceLocked=true and updating patch levels (706/718/719).
     */
    private static ASN1Sequence patchHardwareEnforced(ASN1Sequence origTee) {
        TreeMap<Integer, ASN1Encodable> tags = new TreeMap<>();
        byte[] origVbk = null;
        byte[] origVbh = null;

        for (int i = 0; i < origTee.size(); i++) {
            ASN1Encodable item = origTee.getObjectAt(i);
            if (item instanceof ASN1TaggedObject) {
                ASN1TaggedObject to = (ASN1TaggedObject) item;
                int tagNo = to.getTagNo();
                ASN1Primitive inner = to.getBaseObject().toASN1Primitive();
                if (tagNo == 704 && inner instanceof ASN1Sequence) {
                    ASN1Sequence rot = (ASN1Sequence) inner;
                    if (rot.size() >= 1 && rot.getObjectAt(0) instanceof ASN1OctetString) {
                        origVbk = ((ASN1OctetString) rot.getObjectAt(0)).getOctets();
                    }
                    if (rot.size() >= 4 && rot.getObjectAt(3) instanceof ASN1OctetString) {
                        origVbh = ((ASN1OctetString) rot.getObjectAt(3)).getOctets();
                    }
                } else {
                    tags.put(tagNo, inner);
                }
            }
        }

        // Tag 702: origin = KM_ORIGIN_GENERATED (0)
        tags.put(702, new ASN1Integer(0));
        // Tag 704: RootOfTrust (VERIFIED + deviceLocked=true + valid 32-byte boot key & vbmeta hash)
        tags.put(704, buildRootOfTrust(origVbk, origVbh));
        // Tag 705: osVersion (preserve if present, else derive from Build.VERSION.RELEASE)
        if (!tags.containsKey(705)) {
            tags.put(705, new ASN1Integer(getOsVersionInt()));
        }
        // Tag 706 (YYYYMM), 718 (vendor YYYYMMDD), 719 (boot YYYYMMDD)
        int[] patchInts = getActivePatchInts();
        if (patchInts[0] > 0) tags.put(706, new ASN1Integer(patchInts[0]));
        if (patchInts[1] > 0) {
            tags.put(718, new ASN1Integer(patchInts[1]));
            tags.put(719, new ASN1Integer(patchInts[1]));
        }

        ASN1EncodableVector out = new ASN1EncodableVector();
        for (Map.Entry<Integer, ASN1Encodable> e : tags.entrySet()) {
            out.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
        }
        return new DERSequence(out);
    }

    /**
     * Full Synthetic Fallback (for broken-TEE devices where keystore2 fails generateKey with challenge).
     */
    private static byte[] buildSyntheticLeaf(int callingUid, byte[] pubKeyDer, KeyMaterial signer,
                                             byte[] challenge, int algorithm, int keySize, int ecCurve,
                                             int[] purposes, int[] digests, int[] paddings,
                                             int[] blockModes, boolean noAuthRequired, int requestedSecLevel) {
        try {
            TreeMap<Integer, ASN1Encodable> swTags = new TreeMap<>();
            swTags.put(701, new ASN1Integer(System.currentTimeMillis())); // creationDateTime
            byte[] appIdDer = buildAttestationApplicationId(callingUid);
            if (appIdDer != null) {
                swTags.put(709, new DEROctetString(appIdDer)); // attestationApplicationId
            }

            TreeMap<Integer, ASN1Encodable> teeTags = new TreeMap<>();
            if (purposes != null && purposes.length > 0) teeTags.put(1, intArrayToDerSet(purposes));
            if (algorithm > 0) teeTags.put(2, new ASN1Integer(algorithm));
            if (keySize > 0) teeTags.put(3, new ASN1Integer(keySize));
            if (blockModes != null && blockModes.length > 0) teeTags.put(4, intArrayToDerSet(blockModes));
            if (digests != null && digests.length > 0) teeTags.put(5, intArrayToDerSet(digests));
            if (paddings != null && paddings.length > 0) teeTags.put(6, intArrayToDerSet(paddings));
            if (ecCurve >= 0 && algorithm == KM_ALG_EC) teeTags.put(10, new ASN1Integer(ecCurve));
            if (noAuthRequired) teeTags.put(503, DERNull.INSTANCE);
            teeTags.put(702, new ASN1Integer(0)); // origin = GENERATED
            teeTags.put(704, buildRootOfTrust(null, null));
            teeTags.put(705, new ASN1Integer(getOsVersionInt()));
            int[] patchInts = getActivePatchInts();
            if (patchInts[0] > 0) teeTags.put(706, new ASN1Integer(patchInts[0]));
            if (patchInts[1] > 0) {
                teeTags.put(718, new ASN1Integer(patchInts[1]));
                teeTags.put(719, new ASN1Integer(patchInts[1]));
            }

            ASN1EncodableVector swVec = new ASN1EncodableVector();
            for (Map.Entry<Integer, ASN1Encodable> e : swTags.entrySet()) {
                swVec.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
            }
            ASN1EncodableVector teeVec = new ASN1EncodableVector();
            for (Map.Entry<Integer, ASN1Encodable> e : teeTags.entrySet()) {
                teeVec.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
            }

            int secLvl = (requestedSecLevel == 2) ? 2 : 1;
            ASN1EncodableVector descVec = new ASN1EncodableVector();
            descVec.add(new ASN1Integer(300)); // KeyMint 3 attestationVersion
            descVec.add(new ASN1Enumerated(secLvl));
            descVec.add(new ASN1Integer(300)); // KeyMint 3 keyMintVersion
            descVec.add(new ASN1Enumerated(secLvl));
            descVec.add(new DEROctetString(challenge != null ? challenge : new byte[0]));
            descVec.add(new DEROctetString(new byte[0])); // uniqueId
            descVec.add(new DERSequence(swVec));
            descVec.add(new DERSequence(teeVec));

            Date now = new Date();
            Date notBefore = new Date(now.getTime() - 60_000L);
            if (signer.issuerNotBefore != null && notBefore.before(signer.issuerNotBefore)) {
                notBefore = signer.issuerNotBefore;
            }
            Date notAfter = new Date(now.getTime() + 365L * 86400_000L);
            if (signer.issuerNotAfter != null && notAfter.after(signer.issuerNotAfter)) {
                notAfter = signer.issuerNotAfter;
            }

            SubjectPublicKeyInfo spki = SubjectPublicKeyInfo.getInstance(pubKeyDer);
            BigInteger serial = new BigInteger(62, RNG).add(BigInteger.ONE);
            X509v3CertificateBuilder builder = new X509v3CertificateBuilder(
                    signer.issuerHolder.getSubject(),
                    serial,
                    notBefore,
                    notAfter,
                    new X500Name("CN=Android Keystore Key"),
                    spki);
            builder.addExtension(Extension.keyUsage, true, new KeyUsage(KeyUsage.digitalSignature));
            builder.addExtension(OID_KEY_ATTESTATION, false, new DERSequence(descVec));

            String sigAlg = signer.isEc ? "SHA256withECDSA" : "SHA256withRSA";
            ContentSigner contentSigner = new JcaContentSignerBuilder(sigAlg).build(signer.privateKey);
            return builder.build(contentSigner).getEncoded();
        } catch (Throwable t) {
            Log.w(TAG, "buildSyntheticLeaf failed: " + t.getMessage());
            return null;
        }
    }

    private static DERSet intArrayToDerSet(int[] vals) {
        ASN1EncodableVector v = new ASN1EncodableVector();
        for (int x : vals) v.add(new ASN1Integer(x));
        return new DERSet(v);
    }

    private static byte[] buildAttestationApplicationId(int uid) {
        Context ctx = sContext;
        if (ctx == null) return null;
        try {
            PackageManager pm = ctx.getPackageManager();
            String[] pkgs = pm.getPackagesForUid(uid);
            if (pkgs == null || pkgs.length == 0) return null;

            ASN1EncodableVector pkgInfos = new ASN1EncodableVector();
            Set<String> seenDigests = new HashSet<>();
            ASN1EncodableVector sigDigests = new ASN1EncodableVector();
            MessageDigest sha256 = MessageDigest.getInstance("SHA-256");

            for (String pkg : pkgs) {
                try {
                    PackageInfo pi = pm.getPackageInfo(pkg, PackageManager.GET_SIGNING_CERTIFICATES);
                    ASN1EncodableVector piVec = new ASN1EncodableVector();
                    piVec.add(new DEROctetString(pkg.getBytes(StandardCharsets.UTF_8)));
                    piVec.add(new ASN1Integer(pi.getLongVersionCode()));
                    pkgInfos.add(new DERSequence(piVec));

                    SigningInfo si = pi.signingInfo;
                    Signature[] sigs = (si != null) ? si.getApkContentsSigners() : null;
                    if (sigs != null) {
                        for (Signature sig : sigs) {
                            byte[] d = sha256.digest(sig.toByteArray());
                            String hex = bytesToHex(d);
                            if (seenDigests.add(hex)) {
                                sigDigests.add(new DEROctetString(d));
                            }
                        }
                    }
                } catch (Throwable ignored) {}
            }

            ASN1EncodableVector appId = new ASN1EncodableVector();
            appId.add(new DERSet(pkgInfos));
            appId.add(new DERSet(sigDigests));
            return new DERSequence(appId).getEncoded();
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static DERSequence buildRootOfTrust(byte[] origVbk, byte[] origVbh) {
        byte[] vbk = isNonZero32(origVbk)
                ? origVbk
                : sha256Bytes(("FrameworkForge:vbk:" + Build.BOARD + ":" + Build.DEVICE).getBytes(StandardCharsets.UTF_8));

        byte[] vbh = hexTo32Bytes(SystemProperties.get("ro.boot.vbmeta.digest", ""));
        if (!isNonZero32(vbh)) {
            vbh = isNonZero32(origVbh)
                    ? origVbh
                    : sha256Bytes(("FrameworkForge:vbh:" + Build.FINGERPRINT).getBytes(StandardCharsets.UTF_8));
        }

        ASN1EncodableVector rot = new ASN1EncodableVector();
        rot.add(new DEROctetString(vbk));
        rot.add(ASN1Boolean.TRUE);          // deviceLocked = true
        rot.add(new ASN1Enumerated(0));     // verifiedBootState = VERIFIED (0)
        rot.add(new DEROctetString(vbh));
        return new DERSequence(rot);
    }

    private static boolean isNonZero32(byte[] b) {
        if (b == null || b.length != 32) return false;
        for (byte x : b) if (x != 0) return true;
        return false;
    }

    private static byte[] hexTo32Bytes(String hex) {
        if (hex == null) return null;
        hex = hex.trim();
        if (hex.length() != 64) return null;
        byte[] out = new byte[32];
        for (int i = 0; i < 32; i++) {
            int hi = Character.digit(hex.charAt(i * 2), 16);
            int lo = Character.digit(hex.charAt(i * 2 + 1), 16);
            if (hi < 0 || lo < 0) return null;
            out[i] = (byte) ((hi << 4) | lo);
        }
        return out;
    }

    private static int getOsVersionInt() {
        try {
            String rel = Build.VERSION.RELEASE;
            if (rel != null && !rel.isEmpty()) {
                String[] parts = rel.split("\\.");
                int major = Integer.parseInt(parts[0].replaceAll("[^0-9]", ""));
                int minor = (parts.length > 1) ? Integer.parseInt(parts[1].replaceAll("[^0-9]", "")) : 0;
                int patch = (parts.length > 2) ? Integer.parseInt(parts[2].replaceAll("[^0-9]", "")) : 0;
                return major * 10000 + minor * 100 + patch;
            }
        } catch (Throwable ignored) {}
        return 170000;
    }

    private static int[] getActivePatchInts() {
        String p = SystemProperties.get(PROP_SPOOF_PATCH, "").trim();
        if (p.length() < 10) p = Build.VERSION.SECURITY_PATCH;
        if (p != null && p.length() >= 10 && p.charAt(4) == '-' && p.charAt(7) == '-') {
            try {
                int y = Integer.parseInt(p.substring(0, 4));
                int m = Integer.parseInt(p.substring(5, 7));
                int d = Integer.parseInt(p.substring(8, 10));
                return new int[] { y * 100 + m, y * 10000 + m * 100 + d };
            } catch (Throwable ignored) {}
        }
        return new int[] { 202611, 20261105 };
    }

    // =========================================================================
    // ELIGIBILITY / TARGET FILTERING (Replaces static target.txt!)
    // =========================================================================

    private static boolean isUidEligibleForAttestation(int uid) {
        if (uid < 10000) return false; // Never spoof system_server / root / phone / Settings
        Context ctx = sContext;
        if (ctx == null) return true;
        try {
            PackageManager pm = ctx.getPackageManager();
            String[] pkgs = pm.getPackagesForUid(uid);
            if (pkgs == null || pkgs.length == 0) return false;

            boolean allUserApps = SystemProperties.getBoolean(PROP_TEE_ALL_APPS, true);
            JSONObject configuredApps = null;

            for (String pkg : pkgs) {
                if (CORE_TARGET_PKGS.contains(pkg)) return true;

                // Explicitly configured app in Settings -> App spoofing?
                if (configuredApps == null) {
                    configuredApps = loadConfiguredApps(ctx);
                }
                if (configuredApps != null && configuredApps.has(pkg)) return true;

                if (allUserApps) {
                    try {
                        android.content.pm.ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                        boolean isSystem = (ai.flags & android.content.pm.ApplicationInfo.FLAG_SYSTEM) != 0;
                        boolean isUpdatedSystem = (ai.flags & android.content.pm.ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0;
                        if (!isSystem && !isUpdatedSystem) {
                            return true;
                        }
                    } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static JSONObject loadConfiguredApps(Context ctx) {
        try {
            String raw = Settings.Global.getString(ctx.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY);
            if (raw == null || raw.trim().isEmpty()) {
                sCachedAppsRaw = null;
                sCachedAppsJson = null;
                return null;
            }
            String prevRaw = sCachedAppsRaw;
            JSONObject prevObj = sCachedAppsJson;
            if (prevObj != null && raw.equals(prevRaw)) {
                return prevObj;
            }
            JSONObject parsed = new JSONObject(raw);
            sCachedAppsRaw = raw;
            sCachedAppsJson = parsed;
            return parsed;
        } catch (Throwable ignored) {}
        return null;
    }

    // =========================================================================
    // OP 3, 4, 5, 6, 7: ADMIN OPS (Settings.apk UID 1000 ONLY)
    // =========================================================================

    private static void handleSetKeybox(Parcel data, Parcel reply) {
        String xmlContent = data.readString();
        String source = data.readString();
        String displayName = data.readString();
        String preStatus = data.readString();

        final long token = Binder.clearCallingIdentity();
        try {
            if (xmlContent == null || xmlContent.trim().isEmpty()) {
                reply.writeNoException();
                reply.writeInt(-1);
                reply.writeString("Empty keybox XML");
                return;
            }
            byte[] xmlBytes = xmlContent.getBytes(StandardCharsets.UTF_8);
            ValidationResult localVal = validateKeyboxBytes(xmlBytes, null);
            if (!localVal.structureOk || localVal.certCount == 0) {
                reply.writeNoException();
                reply.writeInt(-1);
                reply.writeString(localVal.error.isEmpty() ? "Invalid Keybox XML (missing ECDSA key/certs)" : localVal.error);
                return;
            }

            if (!writeKeyboxAtomically(xmlBytes)) {
                reply.writeNoException();
                reply.writeInt(-2);
                reply.writeString("Failed writing /data/system/keybox.xml");
                return;
            }

            String kbName = (displayName != null && !displayName.trim().isEmpty())
                    ? displayName.trim()
                    : (localVal.deviceId.isEmpty() ? "Custom" : localVal.deviceId);
            String st = (preStatus != null && !preStatus.isEmpty())
                    ? preStatus
                    : (localVal.expired || localVal.notYetValid ? "expired" : "unverified");

            setPropSafe(PROP_KEYBOX_CLEARED, "0");
            setPropSafe(PROP_KEYBOX_SOURCE, (source != null && !source.isEmpty()) ? source : "custom");
            setPropSafe(PROP_KEYBOX_NAME, kbName);
            setPropSafe(PROP_KEYBOX_STATUS, st);

            invalidateAndReloadKeybox();

            JSONObject resp = new JSONObject();
            resp.put("name", kbName);
            resp.put("certs", localVal.certCount);
            resp.put("expiry", localVal.earliestExpiry);
            resp.put("expired", localVal.expired || localVal.notYetValid);
            resp.put("status", st);

            reply.writeNoException();
            reply.writeInt(0);
            reply.writeString(resp.toString());
        } catch (Throwable t) {
            reply.writeNoException();
            reply.writeInt(-2);
            reply.writeString(t.getMessage());
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void handleClearKeybox(Parcel reply) {
        final long token = Binder.clearCallingIdentity();
        try {
            new File(KEYBOX_PATH).delete();
            new File(LEGACY_TMP_KEYBOX).delete();
            setPropSafe(PROP_KEYBOX_CLEARED, "1");
            setPropSafe(PROP_KEYBOX_NAME, "");
            setPropSafe(PROP_KEYBOX_SOURCE, "");
            setPropSafe(PROP_KEYBOX_STATUS, "none");
            synchronized (LOCK) {
                sParsedKeybox = null;
                sKeyboxMtime = -1L;
            }
            synchronized (sChainCache) {
                sChainCache.clear();
            }
            reply.writeNoException();
            reply.writeInt(0);
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void handleGetKeyboxInfo(Parcel reply) {
        final long token = Binder.clearCallingIdentity();
        try {
            JSONObject info = new JSONObject();
            boolean cleared = "1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"));
            ParsedKeybox kb = cleared ? null : getOrLoadKeybox();
            info.put("present", kb != null && kb.totalCertCount > 0);
            String name = SystemProperties.get(PROP_KEYBOX_NAME, "").trim();
            if (name.isEmpty() && kb != null) name = kb.deviceId;
            if (name.isEmpty()) name = "Custom";
            info.put("name", name);
            info.put("source", SystemProperties.get(PROP_KEYBOX_SOURCE, ""));
            info.put("status", SystemProperties.get(PROP_KEYBOX_STATUS, ""));
            info.put("certs", kb != null ? kb.totalCertCount : 0);
            info.put("expiry", kb != null ? kb.earliestExpiry : "");
            info.put("serverStatus", SystemProperties.get(PROP_KEYBOX_SRV_STATUS, ""));

            reply.writeNoException();
            reply.writeInt(0);
            reply.writeString(info.toString());
        } catch (Throwable t) {
            reply.writeNoException();
            reply.writeInt(-1);
            reply.writeString("{}");
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void handleTriggerFetch(Parcel data, Parcel reply) {
        boolean manualForce = data.readInt() != 0;
        final long token = Binder.clearCallingIdentity();
        try {
            JSONObject report = performAutoOrManualFetch(manualForce);
            if ("updated".equals(report.optString("result"))) {
                forceStopIntegrityTargets();
            }
            reply.writeNoException();
            reply.writeInt(0);
            reply.writeString(report.toString());
        } catch (Throwable t) {
            reply.writeNoException();
            reply.writeInt(-1);
            try {
                JSONObject errObj = new JSONObject();
                errObj.put("result", "error");
                errObj.put("error", t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName());
                reply.writeString(errObj.toString());
            } catch (Throwable ignored) {
                reply.writeString("{\"result\":\"error\"}");
            }
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void handleVerifyCurrent(Parcel reply) {
        final long token = Binder.clearCallingIdentity();
        try {
            JSONObject out = new JSONObject();
            byte[] current = readFileBytes(new File(KEYBOX_PATH));
            if (current == null || current.length == 0) {
                setPropSafe(PROP_KEYBOX_STATUS, "none");
                out.put("status", "none");
                reply.writeNoException();
                reply.writeInt(0);
                reply.writeString(out.toString());
                return;
            }
            Map<String, String> crl = fetchGoogleCrl(12000);
            ValidationResult val = validateKeyboxBytes(current, crl);
            setPropSafe(PROP_KEYBOX_STATUS, val.statusCode());
            if (crl != null) {
                setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
            }
            out.put("status", val.statusCode());
            out.put("valid", val.isValidForUse());
            out.put("certs", val.certCount);
            out.put("expiry", val.earliestExpiry);
            out.put("crlChecked", val.crlChecked);
            out.put("revoked", val.revoked);
            out.put("revokedDetail", val.revokedDetail);
            out.put("name", SystemProperties.get(PROP_KEYBOX_NAME, val.deviceId));
            reply.writeNoException();
            reply.writeInt(0);
            reply.writeString(out.toString());
        } catch (Throwable t) {
            reply.writeNoException();
            reply.writeInt(-1);
            reply.writeString("{\"status\":\"error\"}");
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    // =========================================================================
    // ALWAYSSTRONG MIRROR FETCH + GOOGLE LIVE CRL VERIFICATION (Single Source of Truth)
    // =========================================================================

    private static JSONObject performAutoOrManualFetch(boolean manual) {
        JSONObject out = new JSONObject();
        try {
            byte[] currentBytes = readFileBytes(new File(KEYBOX_PATH));
            String currentSource = SystemProperties.get(PROP_KEYBOX_SOURCE, "");
            Map<String, String> crl = fetchGoogleCrl(15000);
            JSONObject meta = null;
            String srvStatus = null;

            if (!manual) {
                if (crl == null) {
                    out.put("result", "offline");
                    return out;
                }
                if (currentBytes != null && currentBytes.length > 0) {
                    ValidationResult curVal = validateKeyboxBytes(currentBytes, crl);
                    setPropSafe(PROP_KEYBOX_STATUS, curVal.statusCode());
                    setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
                    if (curVal.isValidForUse()) {
                        // Preserve valid custom keybox unconditionally
                        if ("custom".equalsIgnoreCase(currentSource)) {
                            out.put("result", "up_to_date");
                            out.put("status", curVal.statusCode());
                            out.put("name", SystemProperties.get(PROP_KEYBOX_NAME, curVal.deviceId));
                            return out;
                        }
                        meta = fetchMirrorMeta();
                        srvStatus = fetchMirrorStatus();
                        if (srvStatus != null) setPropSafe(PROP_KEYBOX_SRV_STATUS, srvStatus);
                        if (meta != null) {
                            String remoteHash = meta.optString("sha256_xml", "").trim().toLowerCase(Locale.US);
                            String localHash = sha256Hex(currentBytes);
                            if (!remoteHash.isEmpty() && remoteHash.equals(localHash)) {
                                out.put("result", "up_to_date");
                                out.put("status", curVal.statusCode());
                                out.put("name", stripXmlExt(meta.optString("filename", curVal.deviceId)));
                                return out;
                            }
                        } else {
                            out.put("result", "up_to_date");
                            out.put("status", curVal.statusCode());
                            return out;
                        }
                    }
                }
            }

            if (meta == null) {
                meta = fetchMirrorMeta();
            }
            if (srvStatus == null) {
                srvStatus = fetchMirrorStatus();
                if (srvStatus != null) setPropSafe(PROP_KEYBOX_SRV_STATUS, srvStatus);
            }

            byte[] rawB64 = httpGetBytesWithFallback("/key", 25000);
            if (rawB64 == null || rawB64.length == 0) {
                out.put("result", "offline");
                out.put("error", "Could not download keybox from AlwaysStrong mirror.");
                return out;
            }

            byte[] xmlBytes;
            try {
                String trimmed = new String(rawB64, StandardCharsets.UTF_8).replaceAll("\\s+", "");
                xmlBytes = Base64.decode(trimmed, Base64.DEFAULT);
            } catch (Throwable t) {
                out.put("result", "error");
                out.put("error", "Base64 decode failed: " + t.getMessage());
                return out;
            }

            if (xmlBytes == null || xmlBytes.length < 100) {
                out.put("result", "error");
                out.put("error", "Decoded keybox payload is empty or corrupted.");
                return out;
            }

            String downloadedHash = sha256Hex(xmlBytes);
            String remoteName = "";
            String updatedAt = "";
            if (meta != null) {
                String expectedHash = meta.optString("sha256_xml", "").trim().toLowerCase(Locale.US);
                remoteName = stripXmlExt(meta.optString("filename", ""));
                updatedAt = meta.optString("updated_at", "").trim();
                if (updatedAt.length() >= 10) updatedAt = updatedAt.substring(0, 10);
                if (!expectedHash.isEmpty() && !expectedHash.equals(downloadedHash)) {
                    out.put("result", "error");
                    out.put("error", "SHA-256 checksum mismatch vs mirror metadata.");
                    return out;
                }
            }

            ValidationResult val = validateKeyboxBytes(xmlBytes, crl);
            if (remoteName.isEmpty()) {
                remoteName = val.deviceId.isEmpty() ? "evoker-keybox" : val.deviceId;
            }

            out.put("name", remoteName);
            out.put("updatedAt", updatedAt);
            out.put("serverStatus", srvStatus != null ? srvStatus : "");
            out.put("certs", val.certCount);
            out.put("hasEc", val.hasEcKey);
            out.put("expiry", val.earliestExpiry);
            out.put("crlChecked", val.crlChecked);
            out.put("revoked", val.revoked);
            out.put("revokedDetail", val.revokedDetail);
            out.put("status", val.statusCode());
            out.put("error", val.error);

            if (!val.isValidForUse()) {
                out.put("result", "rejected");
                return out;
            }

            boolean sameAsDisk = currentBytes != null && currentBytes.length > 0
                    && downloadedHash.equals(sha256Hex(currentBytes))
                    && !"1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"));

            if (sameAsDisk) {
                setPropSafe(PROP_KEYBOX_NAME, remoteName);
                setPropSafe(PROP_KEYBOX_SOURCE, "auto");
                setPropSafe(PROP_KEYBOX_STATUS, val.statusCode());
                setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
                out.put("result", "up_to_date");
                return out;
            }

            if (!writeKeyboxAtomically(xmlBytes)) {
                out.put("result", "error");
                out.put("error", "Failed writing /data/system/keybox.xml");
                return out;
            }

            setPropSafe(PROP_KEYBOX_CLEARED, "0");
            setPropSafe(PROP_KEYBOX_SOURCE, "auto");
            setPropSafe(PROP_KEYBOX_NAME, remoteName);
            setPropSafe(PROP_KEYBOX_STATUS, val.statusCode());
            setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
            invalidateAndReloadKeybox();

            out.put("result", "updated");
            return out;
        } catch (Throwable t) {
            try {
                out.put("result", "error");
                out.put("error", t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName());
            } catch (Throwable ignored) {}
            return out;
        }
    }

    private static void forceStopIntegrityTargets() {
        ActivityManagerService ams = sAms;
        if (ams == null) return;
        try {
            ams.forceStopPackage("com.google.android.gms", 0);
            ams.forceStopPackage("com.android.vending", 0);
        } catch (Throwable ignored) {}
    }

    // =========================================================================
    // KEYBOX PARSING, PRIVATE KEY LOADING (SEC1 / PKCS#1 / PKCS#8), VALIDATION
    // =========================================================================

    private static ParsedKeybox getOrLoadKeybox() {
        File f = new File(KEYBOX_PATH);
        if (!f.isFile() || f.length() <= 0) return null;
        long mtime = f.lastModified();
        synchronized (LOCK) {
            if (sParsedKeybox != null && mtime == sKeyboxMtime) {
                return sParsedKeybox;
            }
        }
        byte[] bytes = readFileBytes(f);
        if (bytes == null || bytes.length == 0) return null;
        ParsedKeybox parsed = parseKeybox(bytes);
        synchronized (LOCK) {
            sParsedKeybox = parsed;
            sKeyboxMtime = mtime;
        }
        return parsed;
    }

    private static void invalidateAndReloadKeybox() {
        synchronized (LOCK) {
            sParsedKeybox = null;
            sKeyboxMtime = -1L;
        }
        synchronized (sChainCache) {
            sChainCache.clear();
        }
        getOrLoadKeybox();
    }

    private static ParsedKeybox parseKeybox(byte[] xmlBytes) {
        try {
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc = db.parse(new ByteArrayInputStream(xmlBytes));
            doc.getDocumentElement().normalize();

            NodeList kbList = doc.getElementsByTagName("Keybox");
            if (kbList.getLength() == 0) return null;

            ParsedKeybox kb = new ParsedKeybox();
            kb.rawXml = xmlBytes;
            Element kbEl = (Element) kbList.item(0);
            String devId = kbEl.getAttribute("DeviceID");
            kb.deviceId = (devId != null) ? devId.trim() : "";

            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            Date earliestNotAfter = null;

            NodeList keyNodes = doc.getElementsByTagName("Key");
            for (int i = 0; i < keyNodes.getLength(); i++) {
                Element keyEl = (Element) keyNodes.item(i);
                String alg = keyEl.getAttribute("algorithm");
                boolean isEc = "ecdsa".equalsIgnoreCase(alg);
                boolean isRsa = "rsa".equalsIgnoreCase(alg);
                if (!isEc && !isRsa) continue;

                NodeList pkNodes = keyEl.getElementsByTagName("PrivateKey");
                NodeList certNodes = keyEl.getElementsByTagName("Certificate");
                if (pkNodes.getLength() == 0 || certNodes.getLength() == 0) continue;

                String pkPem = pkNodes.item(0).getTextContent().trim();
                PrivateKey privKey = parsePemPrivateKey(pkPem, isEc);
                if (privKey == null) continue;

                ByteArrayOutputStream chainBuf = new ByteArrayOutputStream();
                X509CertificateHolder firstHolder = null;
                Date firstNotBefore = null;
                Date firstNotAfter = null;
                int count = 0;

                for (int c = 0; c < certNodes.getLength(); c++) {
                    String pem = certNodes.item(c).getTextContent().trim();
                    if (!pem.contains("-----BEGIN CERTIFICATE-----")) continue;
                    X509Certificate cert = (X509Certificate) cf.generateCertificate(
                            new ByteArrayInputStream(pem.getBytes(StandardCharsets.UTF_8)));
                    byte[] der = cert.getEncoded();
                    chainBuf.write(der);
                    if (firstHolder == null) {
                        firstHolder = new X509CertificateHolder(der);
                        firstNotBefore = cert.getNotBefore();
                        firstNotAfter = cert.getNotAfter();
                    }
                    Date na = cert.getNotAfter();
                    if (na != null && (earliestNotAfter == null || na.before(earliestNotAfter))) {
                        earliestNotAfter = na;
                    }
                    count++;
                }

                if (firstHolder != null && count > 0) {
                    KeyMaterial km = new KeyMaterial();
                    km.privateKey = privKey;
                    km.isEc = isEc;
                    km.issuerHolder = firstHolder;
                    km.issuerNotBefore = firstNotBefore;
                    km.issuerNotAfter = firstNotAfter;
                    km.caChainConcatDer = chainBuf.toByteArray();
                    km.certCount = count;
                    if (isEc) kb.ecKey = km;
                    else kb.rsaKey = km;
                    kb.totalCertCount += count;
                }
            }

            if (earliestNotAfter != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd", Locale.US);
                sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
                kb.earliestExpiry = sdf.format(earliestNotAfter);
            }

            return (kb.ecKey != null || kb.rsaKey != null) ? kb : null;
        } catch (Throwable t) {
            Log.e(TAG, "parseKeybox failed: " + t.getMessage());
            return null;
        }
    }

    /**
     * Parses PKCS#8 ("BEGIN PRIVATE KEY"), SEC1 EC ("BEGIN EC PRIVATE KEY"),
     * and PKCS#1 RSA ("BEGIN RSA PRIVATE KEY") PEM blocks using built-in BouncyCastle.
     */
    private static PrivateKey parsePemPrivateKey(String pem, boolean expectEc) {
        try {
            boolean isSec1Ec = pem.contains("BEGIN EC PRIVATE KEY");
            boolean isPkcs1Rsa = pem.contains("BEGIN RSA PRIVATE KEY");
            String b64 = pem.replaceAll("-----BEGIN [^-]+-----", "")
                    .replaceAll("-----END [^-]+-----", "")
                    .replaceAll("\\s+", "");
            byte[] der = Base64.decode(b64, Base64.DEFAULT);
            byte[] pkcs8Der;

            if (isSec1Ec) {
                ECPrivateKey ecKey = ECPrivateKey.getInstance(ASN1Sequence.getInstance(der));
                ASN1Encodable params = ecKey.getParametersObject();
                if (params == null) {
                    // Default P-256 (secp256r1 / prime256v1) if omitted
                    params = new ASN1ObjectIdentifier("1.2.840.10045.3.1.7");
                }
                AlgorithmIdentifier algId = new AlgorithmIdentifier(X9ObjectIdentifiers.id_ecPublicKey, params);
                PrivateKeyInfo pki = new PrivateKeyInfo(algId, ecKey);
                pkcs8Der = pki.getEncoded();
            } else if (isPkcs1Rsa) {
                RSAPrivateKey rsaKey = RSAPrivateKey.getInstance(ASN1Sequence.getInstance(der));
                AlgorithmIdentifier algId = new AlgorithmIdentifier(PKCSObjectIdentifiers.rsaEncryption, DERNull.INSTANCE);
                PrivateKeyInfo pki = new PrivateKeyInfo(algId, rsaKey);
                pkcs8Der = pki.getEncoded();
            } else {
                pkcs8Der = der;
            }

            KeyFactory kf = KeyFactory.getInstance(expectEc ? "EC" : "RSA");
            return kf.generatePrivate(new PKCS8EncodedKeySpec(pkcs8Der));
        } catch (Throwable t) {
            Log.e(TAG, "parsePemPrivateKey failed (ec=" + expectEc + "): " + t.getMessage());
            return null;
        }
    }

    private static ValidationResult validateKeyboxBytes(byte[] xmlBytes, Map<String, String> crlEntries) {
        ValidationResult res = new ValidationResult();
        res.crlChecked = (crlEntries != null);
        try {
            String head = new String(xmlBytes, 0, Math.min(xmlBytes.length, 4096), StandardCharsets.UTF_8);
            if (!head.contains("Keybox") && !head.contains("AndroidAttestation")) {
                res.error = "Missing <Keybox> element";
                return res;
            }
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc = db.parse(new ByteArrayInputStream(xmlBytes));
            doc.getDocumentElement().normalize();

            NodeList kbList = doc.getElementsByTagName("Keybox");
            if (kbList.getLength() == 0) {
                res.error = "No <Keybox> element";
                return res;
            }
            String devId = ((Element) kbList.item(0)).getAttribute("DeviceID");
            res.deviceId = (devId != null) ? devId.trim() : "";

            NodeList keyNodes = doc.getElementsByTagName("Key");
            for (int i = 0; i < keyNodes.getLength(); i++) {
                Element keyEl = (Element) keyNodes.item(i);
                String alg = keyEl.getAttribute("algorithm");
                NodeList pks = keyEl.getElementsByTagName("PrivateKey");
                NodeList certs = keyEl.getElementsByTagName("Certificate");
                if ("ecdsa".equalsIgnoreCase(alg) && pks.getLength() > 0 && certs.getLength() > 0) {
                    PrivateKey pk = parsePemPrivateKey(pks.item(0).getTextContent().trim(), true);
                    if (pk != null) res.hasEcKey = true;
                }
            }

            NodeList certNodes = doc.getElementsByTagName("Certificate");
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            Date now = new Date();
            Date earliestNotAfter = null;

            for (int i = 0; i < certNodes.getLength(); i++) {
                String pem = certNodes.item(i).getTextContent().trim();
                if (!pem.contains("-----BEGIN CERTIFICATE-----")) continue;
                X509Certificate cert = (X509Certificate) cf.generateCertificate(
                        new ByteArrayInputStream(pem.getBytes(StandardCharsets.UTF_8)));
                res.certCount++;

                Date nb = cert.getNotBefore();
                Date na = cert.getNotAfter();
                if (na != null) {
                    if (earliestNotAfter == null || na.before(earliestNotAfter)) earliestNotAfter = na;
                    if (now.after(na)) res.expired = true;
                }
                if (nb != null && now.before(nb)) res.notYetValid = true;

                if (crlEntries != null && !res.revoked) {
                    String hex = cert.getSerialNumber().toString(16).toLowerCase(Locale.US);
                    String status = crlEntries.get(hex);
                    if (status == null && (hex.length() % 2 == 1)) status = crlEntries.get("0" + hex);
                    if (status != null) {
                        res.revoked = true;
                        res.revokedDetail = status + " (" + hex + ")";
                    }
                }
            }

            if (earliestNotAfter != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd", Locale.US);
                sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
                res.earliestExpiry = sdf.format(earliestNotAfter);
            }

            res.structureOk = (res.certCount > 0 && res.hasEcKey);
            if (!res.hasEcKey) res.error = "Missing valid ECDSA private key or certificate chain";
        } catch (Throwable t) {
            res.structureOk = false;
            res.error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
        }
        return res;
    }

    // =========================================================================
    // NETWORK & FILE HELPERS
    // =========================================================================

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
                if (!stripped.equals(norm)) map.put(stripped, detail);
            }
            return map;
        } catch (Throwable ignored) {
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
        if (s.isEmpty() || s.length() > 64 || s.contains("<") || s.contains("{")) return null;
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
            if (conn.getResponseCode() != 200) return null;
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

    private static boolean writeKeyboxAtomically(byte[] data) {
        try {
            File tmp = new File(KEYBOX_TMP_PATH);
            File dst = new File(KEYBOX_PATH);
            try (FileOutputStream fos = new FileOutputStream(tmp)) {
                fos.write(data);
                fos.getFD().sync();
            }
            try { Os.chmod(tmp.getAbsolutePath(), 0600); } catch (Throwable ignored) {}
            if (!tmp.renameTo(dst)) {
                tmp.delete();
                return false;
            }
            try { Os.chmod(dst.getAbsolutePath(), 0600); } catch (Throwable ignored) {}
            new File(LEGACY_TMP_KEYBOX).delete();
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "writeKeyboxAtomically failed: " + t.getMessage());
            return false;
        }
    }

    private static byte[] readFileBytes(File f) {
        if (!f.isFile() || f.length() <= 0 || !f.canRead()) return null;
        try (FileInputStream fis = new FileInputStream(f);
             ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
            byte[] buf = new byte[4096];
            int n;
            while ((n = fis.read(buf)) != -1) baos.write(buf, 0, n);
            return baos.toByteArray();
        } catch (Throwable ignored) {
            return null;
        }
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

    private static byte[] sha256Bytes(byte[] data) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(data);
        } catch (Throwable ignored) {
            return new byte[32];
        }
    }

    private static String sha256Hex(byte[] data) {
        return bytesToHex(sha256Bytes(data));
    }

    private static String bytesToHex(byte[] data) {
        StringBuilder sb = new StringBuilder(data.length * 2);
        for (byte b : data) {
            sb.append(Character.forDigit((b >> 4) & 0xF, 16));
            sb.append(Character.forDigit(b & 0xF, 16));
        }
        return sb.toString();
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
