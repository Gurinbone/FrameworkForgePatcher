package com.android.server.spoof;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.hardware.security.keymint.Tag;
import android.os.Binder;
import android.os.Build;
import android.os.Parcel;
import android.os.SystemProperties;
import android.provider.Settings;
import android.security.KeyStore2;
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
import com.android.internal.org.bouncycastle.asn1.x509.AuthorityKeyIdentifier;
import com.android.internal.org.bouncycastle.asn1.x509.BasicConstraints;
import com.android.internal.org.bouncycastle.asn1.x509.Extension;
import com.android.internal.org.bouncycastle.asn1.x509.Extensions;
import com.android.internal.org.bouncycastle.asn1.x509.KeyUsage;
import com.android.internal.org.bouncycastle.asn1.x509.SubjectKeyIdentifier;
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
import org.w3c.dom.Node;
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

    public static final int STATUS_OK = 0;
    public static final int STATUS_PASSTHROUGH = 1;

    // Issuer keybox security level parsed from Cert #0 Subject DN (O=TEE vs O=StrongBox)
    private static final int ISSUER_SEC_UNSPECIFIED = 0;
    private static final int ISSUER_SEC_TEE = 1;
    private static final int ISSUER_SEC_STRONGBOX = 2;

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
    private static final String PROP_VBMETA_DIGEST = "persist.sys.spoof.vbmeta_digest";
    private static final String PROP_LEAF_MODE = "persist.sys.spoof.leaf_mode";
    private static final long UNDEFINED_NOT_AFTER_MS = 253402300799000L; // 9999-12-31T23:59:59Z (AOSP KeyMint)

    private static final String MIRROR_HTTPS = "https://evoker.qzz.io";
    private static final String MIRROR_HTTP = "http://evoker.qzz.io";
    private static final String GOOGLE_CRL_URL = "https://android.googleapis.com/attestation/status";
    private static final String USER_AGENT = "AlwaysStrong/1.0";

    private static final ASN1ObjectIdentifier OID_KEY_ATTESTATION =
            new ASN1ObjectIdentifier("1.3.6.1.4.1.11129.2.1.17");
    private static final ASN1ObjectIdentifier OID_RKP_PROV_INFO =
            new ASN1ObjectIdentifier("1.3.6.1.4.1.11129.2.1.30");
    private static final ASN1ObjectIdentifier OID_KEY_USAGE =
            new ASN1ObjectIdentifier("2.5.29.15");

    // KeyMint Algorithm & Purpose constants (android.hardware.security.keymint)
    private static final int KM_ALG_RSA = 1;
    private static final int KM_ALG_EC = 3;
    private static final int KM_PURPOSE_ENCRYPT = 0;
    private static final int KM_PURPOSE_DECRYPT = 1;
    private static final int KM_PURPOSE_SIGN = 2;
    private static final int KM_PURPOSE_WRAP_KEY = 5;
    private static final int KM_PURPOSE_AGREE_KEY = 6;
    private static final int KM_PURPOSE_ATTEST_KEY = 7;

    // Core always-attested packages
    private static final Set<String> CORE_TARGET_PKGS = new HashSet<>(Arrays.asList(
            "com.google.android.gms",
            "com.android.vending",
            "com.google.android.gsf",
            "io.github.vvb2060.keyattestation"
    ));

    private static final String[] VINTF_MANIFEST_DIRS = new String[] {
            "/system/etc/vintf/manifest",
            "/system_ext/etc/vintf/manifest",
            "/product/etc/vintf/manifest",
            "/vendor/etc/vintf/manifest",
            "/odm/etc/vintf/manifest"
    };
    private static final String[] VINTF_MANIFEST_FILES = new String[] {
            "/system/etc/vintf/manifest.xml",
            "/system_ext/etc/vintf/manifest.xml",
            "/product/etc/vintf/manifest.xml",
            "/vendor/etc/vintf/manifest.xml",
            "/odm/etc/vintf/manifest.xml"
    };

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

    // Cached Android 16/17 KeyMint 4/5 MODULE_HASH (SHA-256 of KeyStore2 supplementary DER pre-image)
    private static volatile byte[] sCachedModuleHash = null;
    private static volatile boolean sModuleHashChecked = false;

    // Cached VINTF per-instance KeyMint version (default TEE vs strongbox)
    private static volatile int sCachedTeeKmVer = -1;
    private static volatile int sCachedSbKmVer = -1;

    // Cached hardware verifiedBootKey observed from real TEE/StrongBox leaf for synthetic consistency
    private static volatile byte[] sCachedHardwareVbk = null;
    private static volatile String sLastVbkSource = "none";

    // Cached configured apps JSON (avoids re-parsing Settings.Global on every attestation check)
    private static volatile String sCachedAppsRaw = null;
    private static volatile JSONObject sCachedAppsJson = null;

    // Bounded LRU cache keyed by uid:a:<alias>, uid:id:<keyId>, uid:spki:<sha256>
    private static final int MAX_CHAIN_CACHE = 512;
    private static final Map<String, ChainCacheEntry> sChainCache = new LinkedHashMap<String, ChainCacheEntry>(128, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, ChainCacheEntry> eldest) {
            return size() > MAX_CHAIN_CACHE;
        }
    };

    private static final class ChainCacheEntry {
        final byte[] leaf;
        final byte[] chain;
        final int osVersion;
        final int osPatchLevel;
        final int vendorBootPatchLevel;
        final int effectiveSecLevel;

        ChainCacheEntry(byte[] leaf, byte[] chain, int osVersion, int osPatchLevel,
                        int vendorBootPatchLevel, int effectiveSecLevel) {
            this.leaf = leaf;
            this.chain = chain;
            this.osVersion = osVersion;
            this.osPatchLevel = osPatchLevel;
            this.vendorBootPatchLevel = vendorBootPatchLevel;
            this.effectiveSecLevel = effectiveSecLevel;
        }
    }

    private static final class KeyMaterial {
        PrivateKey privateKey;
        boolean isEc;
        X509CertificateHolder issuerHolder;
        Date issuerNotBefore;
        Date issuerNotAfter;
        byte[] caChainConcatDer;
        int certCount;
        int issuerSecurityLevel;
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
        Log.i(TAG, "SystemServer KeyboxVault initialized (rootless in-framework v2.1.3-isoB sterile-leaf / Domain.GRANT mode).");

        // Synchronize non-zero vbmeta digest prop and warm KeyMint 4 MODULE_HASH at boot
        try {
            ensureSyncedVbmetaDigestProp();
            getModuleHashBytes();
        } catch (Throwable ignored) {}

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

        long keyId = 0L;
        String spkiSha256Hex = "";
        Map<Integer, byte[]> attestIds = null;
        boolean hasAttestKey = false;
        long rsaPublicExponent = 0L;
        int[] mgfDigests = null;
        long certNotBefore = Long.MIN_VALUE;
        long certNotAfter = Long.MIN_VALUE;
        byte[] certSerial = null;
        byte[] certSubject = null;
        int extraFlags = 0;
        long activeDateTime = Long.MIN_VALUE;
        long origExpireDateTime = Long.MIN_VALUE;
        long usageExpireDateTime = Long.MIN_VALUE;
        int usageCountLimit = -1;
        if (data.dataAvail() > 0) {
            keyId = data.readLong();
            if (data.dataAvail() > 0) {
                String s = data.readString();
                if (s != null) spkiSha256Hex = s;
            }
            if (data.dataAvail() > 0) {
                int idCount = data.readInt();
                if (idCount > 0 && idCount <= 16) {
                    attestIds = new TreeMap<>();
                    for (int i = 0; i < idCount; i++) {
                        int tagNo = data.readInt();
                        byte[] val = data.createByteArray();
                        if (val != null && val.length > 0 && ((tagNo >= 710 && tagNo <= 717) || tagNo == 723)) {
                            attestIds.put(tagNo, val);
                        }
                    }
                }
            }
            if (data.dataAvail() > 0) {
                hasAttestKey = data.readInt() != 0;
            }
            // Extended v2.1.3 sterile-leaf metadata (backwards compatible)
            if (data.dataAvail() > 0) {
                rsaPublicExponent = data.readLong();
                if (data.dataAvail() > 0) mgfDigests = data.createIntArray();
                if (data.dataAvail() > 0) certNotBefore = data.readLong();
                if (data.dataAvail() > 0) certNotAfter = data.readLong();
                if (data.dataAvail() > 0) certSerial = data.createByteArray();
                if (data.dataAvail() > 0) certSubject = data.createByteArray();
                if (data.dataAvail() > 0) extraFlags = data.readInt();
                if (data.dataAvail() > 0) activeDateTime = data.readLong();
                if (data.dataAvail() > 0) origExpireDateTime = data.readLong();
                if (data.dataAvail() > 0) usageExpireDateTime = data.readLong();
                if (data.dataAvail() > 0) usageCountLimit = data.readInt();
            }
        }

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
                reply.writeInt(STATUS_PASSTHROUGH);
                return;
            }

            // Match AlwaysStrong / TEESimulator-RS: preserve requested security level (1=TEE, 2=StrongBox)
            // directly under the active keybox without rejecting StrongBox (-68) or clamping 2 -> 1.
            int effectiveSecLevel = resolveEffectiveSecLevel(requestedSecLevel);
            boolean isAttestKeyPurpose = hasPurpose(purposes, KM_PURPOSE_ATTEST_KEY);
            int[] diag = new int[2]; // [0]=attestVer, [1]=swHasModHash (0/1)
            String[] origDiag = new String[1];
            byte[] forgedLeaf = null;
            String modeUsed = "sterile";
            String leafModePref = SystemProperties.get(PROP_LEAF_MODE, "sterile").trim();
            boolean preferResign = "resign".equalsIgnoreCase(leafModePref);

            if (preferResign && origLeafDer != null && origLeafDer.length > 0) {
                forgedLeaf = resignLeafHack(origLeafDer, signerMat, challenge, effectiveSecLevel,
                        attestIds, isAttestKeyPurpose, diag);
                if (forgedLeaf != null) modeUsed = "leaf-resign";
            }
            if (forgedLeaf == null) {
                forgedLeaf = buildSterileLeaf(callingUid, origLeafDer, fallbackPubKeyDer, signerMat, challenge,
                        algorithm, keySize, ecCurve, purposes, digests, paddings, blockModes,
                        noAuthRequired, effectiveSecLevel, attestIds,
                        rsaPublicExponent, mgfDigests, certNotBefore, certNotAfter, certSerial, certSubject,
                        extraFlags, activeDateTime, origExpireDateTime, usageExpireDateTime, usageCountLimit,
                        diag, origDiag);
                if (forgedLeaf != null) {
                    modeUsed = (origLeafDer != null && origLeafDer.length > 0) ? "sterile-hw" : "sterile-synth";
                }
            }
            if (forgedLeaf == null && origLeafDer != null && origLeafDer.length > 0) {
                forgedLeaf = resignLeafHack(origLeafDer, signerMat, challenge, effectiveSecLevel,
                        attestIds, isAttestKeyPurpose, diag);
                if (forgedLeaf != null) modeUsed = "leaf-resign-fb";
            }

            if (forgedLeaf == null) {
                reply.writeNoException();
                reply.writeInt(STATUS_PASSTHROUGH);
                return;
            }

            int osVer = getOsVersionInt();
            int[] patchInts = getActivePatchInts();
            int osPatch = patchInts[0];
            int vbPatch = patchInts[1];

            if (spkiSha256Hex.isEmpty()) {
                spkiSha256Hex = extractSpkiSha256Hex(forgedLeaf);
            }
            ChainCacheEntry entry = new ChainCacheEntry(
                    forgedLeaf, signerMat.caChainConcatDer, osVer, osPatch, vbPatch, effectiveSecLevel);
            putChainCache(callingUid, alias, keyId, spkiSha256Hex, entry);

            String issuerTag = (signerMat.issuerSecurityLevel == ISSUER_SEC_STRONGBOX) ? "SB"
                    : (signerMat.issuerSecurityLevel == ISSUER_SEC_TEE ? "TEE" : "OEM");
            Log.i(TAG, "Attested uid=" + callingUid + " alg=" + (wantRsa ? "RSA" : "EC")
                    + " secLvl=" + effectiveSecLevel
                    + " issuer=" + issuerTag
                    + " attestVer=" + diag[0]
                    + " swModHash=" + (diag[1] != 0)
                    + " vbkSrc=" + sLastVbkSource
                    + " attestKey=" + hasAttestKey
                    + " mode=" + modeUsed
                    + " attestIds=" + (attestIds != null ? attestIds.size() : 0)
                    + " keyId=" + keyId
                    + " certs=" + (signerMat.certCount + 1)
                    + (origDiag[0] != null ? " " + origDiag[0] : ""));

            reply.writeNoException();
            reply.writeInt(STATUS_OK); // success
            reply.writeByteArray(forgedLeaf);
            reply.writeByteArray(signerMat.caChainConcatDer);
            reply.writeInt(osVer);
            reply.writeInt(osPatch);
            reply.writeInt(vbPatch);
            reply.writeInt(effectiveSecLevel);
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
        long keyId = 0L;
        String spkiSha256Hex = "";
        byte[] origLeafDer = null;
        int requestedSecLevel = 1;
        if (data.dataAvail() > 0) {
            keyId = data.readLong();
            if (data.dataAvail() > 0) {
                String s = data.readString();
                if (s != null) spkiSha256Hex = s;
            }
            if (data.dataAvail() > 0) {
                origLeafDer = data.createByteArray();
            }
            if (data.dataAvail() > 0) {
                requestedSecLevel = data.readInt();
            }
        }

        final long token = Binder.clearCallingIdentity();
        try {
            if (!isMasterEnabled() || "1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
                reply.writeNoException();
                reply.writeInt(1);
                return;
            }

            ChainCacheEntry cached = lookupChainCache(callingUid, alias, keyId, spkiSha256Hex);
            if (cached == null && origLeafDer != null && origLeafDer.length > 0
                    && isUidEligibleForAttestation(callingUid)) {
                ParsedKeybox kb = getOrLoadKeybox();
                if (kb != null && (kb.ecKey != null || kb.rsaKey != null)) {
                    X509CertificateHolder origHolder = null;
                    try {
                        origHolder = new X509CertificateHolder(origLeafDer);
                    } catch (Throwable ignored) {}
                    if (origHolder != null && origHolder.getExtension(OID_KEY_ATTESTATION) != null) {
                        boolean wantRsa = isRsaSubjectPublicKey(origHolder);
                        KeyMaterial signerMat = wantRsa
                                ? (kb.rsaKey != null ? kb.rsaKey : kb.ecKey)
                                : (kb.ecKey != null ? kb.ecKey : kb.rsaKey);
                        if (signerMat != null && signerMat.privateKey != null && signerMat.issuerHolder != null) {
                            X500Name origIssuer = origHolder.getIssuer();
                            X500Name kbIssuer = signerMat.issuerHolder.getSubject();
                            if (origIssuer == null || kbIssuer == null || !origIssuer.equals(kbIssuer)) {
                                int effSecLvl = resolveEffectiveSecLevel(requestedSecLevel);
                                byte[] forged = resignLeafHack(origLeafDer, signerMat, null,
                                        effSecLvl, null, false, null);
                                if (forged != null) {
                                    int osVer = getOsVersionInt();
                                    int[] patchInts = getActivePatchInts();
                                    cached = new ChainCacheEntry(
                                            forged, signerMat.caChainConcatDer, osVer, patchInts[0], patchInts[1], effSecLvl);
                                    if (spkiSha256Hex.isEmpty()) {
                                        spkiSha256Hex = extractSpkiSha256Hex(forged);
                                    }
                                    putChainCache(callingUid, alias, keyId, spkiSha256Hex, cached);
                                    Log.i(TAG, "Re-attested getKeyEntry uid=" + callingUid
                                            + " keyId=" + keyId + " outSecLvl=" + effSecLvl
                                            + " certs=" + (signerMat.certCount + 1));
                                }
                            }
                        }
                    }
                }
            }

            if (cached != null && cached.leaf != null && cached.chain != null) {
                reply.writeNoException();
                reply.writeInt(STATUS_OK);
                reply.writeByteArray(cached.leaf);
                reply.writeByteArray(cached.chain);
                reply.writeInt(cached.osVersion);
                reply.writeInt(cached.osPatchLevel);
                reply.writeInt(cached.vendorBootPatchLevel);
                reply.writeInt(cached.effectiveSecLevel);
            } else {
                reply.writeNoException();
                reply.writeInt(1);
            }
        } catch (Throwable t) {
            Log.w(TAG, "handleGetCachedChain error: " + t.getMessage());
            reply.writeNoException();
            reply.writeInt(1);
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void putChainCache(int uid, String alias, long keyId, String spkiSha256Hex, ChainCacheEntry entry) {
        synchronized (sChainCache) {
            if (alias != null && !alias.isEmpty()) {
                sChainCache.put(uid + ":a:" + alias, entry);
            }
            if (keyId != 0L) {
                sChainCache.put(uid + ":id:" + keyId, entry);
            }
            if (spkiSha256Hex != null && !spkiSha256Hex.isEmpty()) {
                sChainCache.put(uid + ":spki:" + spkiSha256Hex, entry);
                // Global SPKI index enables Android 16/17 Domain.GRANT cross-UID / isolated-service reads
                sChainCache.put("spki:" + spkiSha256Hex, entry);
            }
        }
    }

    private static ChainCacheEntry lookupChainCache(int uid, String alias, long keyId, String spkiSha256Hex) {
        synchronized (sChainCache) {
            ChainCacheEntry e = null;
            if (alias != null && !alias.isEmpty()) {
                e = sChainCache.get(uid + ":a:" + alias);
            }
            if (e == null && keyId != 0L) {
                e = sChainCache.get(uid + ":id:" + keyId);
            }
            if (e == null && spkiSha256Hex != null && !spkiSha256Hex.isEmpty()) {
                e = sChainCache.get(uid + ":spki:" + spkiSha256Hex);
                if (e == null) {
                    e = sChainCache.get("spki:" + spkiSha256Hex);
                }
            }
            return e;
        }
    }

    private static boolean hasPurpose(int[] purposes, int target) {
        if (purposes == null) return false;
        for (int p : purposes) {
            if (p == target) return true;
        }
        return false;
    }

    private static boolean isRsaSubjectPublicKey(X509CertificateHolder holder) {
        try {
            SubjectPublicKeyInfo spki = holder.getSubjectPublicKeyInfo();
            if (spki != null && spki.getAlgorithm() != null) {
                return PKCSObjectIdentifiers.rsaEncryption.equals(spki.getAlgorithm().getAlgorithm());
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static String extractSpkiSha256Hex(byte[] certDer) {
        if (certDer == null || certDer.length == 0) return "";
        try {
            X509CertificateHolder holder = new X509CertificateHolder(certDer);
            SubjectPublicKeyInfo spki = holder.getSubjectPublicKeyInfo();
            if (spki != null) {
                return bytesToHex(sha256Bytes(spki.getEncoded()));
            }
        } catch (Throwable ignored) {}
        return "";
    }

    private static boolean sequenceContainsTag(ASN1Sequence seq, int targetTag) {
        if (seq == null) return false;
        for (int i = 0; i < seq.size(); i++) {
            ASN1Encodable item = seq.getObjectAt(i);
            if (item instanceof ASN1TaggedObject && ((ASN1TaggedObject) item).getTagNo() == targetTag) {
                return true;
            }
        }
        return false;
    }

    /**
     * Leaf-Hack mode (aligned with AlwaysStrong / TEESimulator-RS AttestationPatcher):
     * Preserves the REAL hardware TEE/StrongBox public key & softwareEnforced (including exact
     * attestationApplicationId + attestationChallenge + KeyMint 4/5 softwareEnforced MODULE_HASH),
     * patches teeEnforced RootOfTrust to VERIFIED/deviceLocked=true + active security patch levels
     * (never injecting Tag 724 into teeEnforced), preserves original leaf extensions cleanly, and
     * re-signs with keybox.xml.
     */
    private static byte[] resignLeafHack(byte[] origLeafDer, KeyMaterial signer,
                                         byte[] challenge, int requestedSecLevel,
                                         Map<Integer, byte[]> extraAttestIds,
                                         boolean isAttestKeyPurpose,
                                         int[] diagOut) {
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

            // Guard against OEM HALs that emit swapped softwareEnforced / teeEnforced lists
            if (sequenceContainsTag(swEnforced, 704) && !sequenceContainsTag(teeEnforced, 704)) {
                ASN1Sequence tmp = swEnforced;
                swEnforced = teeEnforced;
                teeEnforced = tmp;
            }

            // Preserve TEE(1) or StrongBox(2) directly without clamping 2 -> 1 (matches TEESimulator-RS)
            int secLvl = origAttestSec.intValueExact();
            if (secLvl < 1) secLvl = (requestedSecLevel == 2) ? 2 : 1;
            int kmSecLvl = origKmSec.intValueExact();
            if (kmSecLvl < 1) kmSecLvl = secLvl;

            int verInt = 300;
            try { verInt = attestVer.intValueExact(); } catch (Throwable ignored) {}

            // KeyMint 4/5: Tag 724 (MODULE_HASH) belongs ONLY in softwareEnforced, NEVER in teeEnforced!
            boolean[] swHasModHash = new boolean[1];
            ASN1Sequence patchedSw = patchSoftwareEnforced(swEnforced, verInt >= 400, swHasModHash);
            ASN1Sequence patchedTee = patchHardwareEnforced(teeEnforced, extraAttestIds);

            if (diagOut != null && diagOut.length >= 2) {
                diagOut[0] = verInt;
                diagOut[1] = swHasModHash[0] ? 1 : 0;
            }

            ASN1EncodableVector newDescVec = new ASN1EncodableVector();
            newDescVec.add(attestVer);
            newDescVec.add(new ASN1Enumerated(secLvl));
            newDescVec.add(kmVer);
            newDescVec.add(new ASN1Enumerated(kmSecLvl));
            newDescVec.add(challenge != null ? new DEROctetString(challenge) : origChallenge);
            newDescVec.add(origUniqueId);
            newDescVec.add(patchedSw);
            newDescVec.add(patchedTee);
            DERSequence newKeyDesc = new DERSequence(newDescVec);

            // Preserve original serial (>0), subject, public key, and original leaf validity
            // (matches TEESimulator-RS AttestationPatcher: never clamp leaf notAfter to issuer expiry)
            BigInteger serial = origHolder.getSerialNumber();
            if (serial == null || serial.signum() <= 0) {
                serial = BigInteger.ONE;
            }
            Date notBefore = origHolder.getNotBefore();
            if (notBefore == null) notBefore = new Date(0L);
            Date notAfter = origHolder.getNotAfter();
            if (notAfter == null || notAfter.before(notBefore)) {
                notAfter = new Date(UNDEFINED_NOT_AFTER_MS);
            }

            X500Name issuerDn = signer.issuerHolder.getSubject();
            X500Name subjectDn = origHolder.getSubject();
            if (subjectDn == null) subjectDn = new X500Name("CN=Android Keystore Key");
            SubjectPublicKeyInfo spki = origHolder.getSubjectPublicKeyInfo();

            X509v3CertificateBuilder builder = new X509v3CertificateBuilder(
                    issuerDn, serial, notBefore, notAfter, subjectDn, spki);

            // Copy original leaf extensions verbatim (replacing only OID_KEY_ATTESTATION) to match
            // TEESimulator-RS AttestationPatcher: never synthesize extra SKI/AKI extensions if absent,
            // and update AKI only if the hardware leaf itself carried one.
            boolean addedKeyUsage = false;
            boolean addedAttest = false;
            Extensions origExts = origHolder.getExtensions();
            if (origExts != null) {
                ASN1ObjectIdentifier[] oids = origExts.getExtensionOIDs();
                if (oids != null) {
                    for (ASN1ObjectIdentifier oid : oids) {
                        if (OID_KEY_ATTESTATION.equals(oid)) {
                            builder.addExtension(OID_KEY_ATTESTATION, false, newKeyDesc);
                            addedAttest = true;
                        } else if (OID_RKP_PROV_INFO.equals(oid)) {
                            // Never carry CA-only RKP provisioning extension onto a leaf
                            continue;
                        } else if (Extension.authorityKeyIdentifier.equals(oid)) {
                            byte[] issuerSki = extractSubjectKeyId(signer.issuerHolder);
                            if (issuerSki != null && issuerSki.length > 0) {
                                builder.addExtension(Extension.authorityKeyIdentifier, false,
                                        new AuthorityKeyIdentifier(issuerSki));
                            }
                        } else {
                            Extension ext = origExts.getExtension(oid);
                            if (ext != null) {
                                builder.addExtension(ext);
                                if (OID_KEY_USAGE.equals(oid)) addedKeyUsage = true;
                            }
                        }
                    }
                }
            }
            if (!addedKeyUsage) {
                int kuBits = isAttestKeyPurpose ? KeyUsage.keyCertSign : KeyUsage.digitalSignature;
                builder.addExtension(Extension.keyUsage, true, new KeyUsage(kuBits));
            }
            if (!addedAttest) {
                builder.addExtension(OID_KEY_ATTESTATION, false, newKeyDesc);
            }

            String sigAlg = signer.isEc ? "SHA256withECDSA" : "SHA256withRSA";
            ContentSigner contentSigner = new JcaContentSignerBuilder(sigAlg).build(signer.privateKey);
            return builder.build(contentSigner).getEncoded();
        } catch (Throwable t) {
            Log.w(TAG, "resignLeafHack failed: " + t.getMessage());
            return null;
        }
    }

    /**
     * Patches softwareEnforced: preserves all original software tags sorted by tag number,
     * and ensures KeyMint 4/5 Tag 724 (MODULE_HASH) is present in softwareEnforced (where AOSP
     * KeyAttestationTest & TEESimulator-RS mandate it) when attestVer >= 400.
     */
    private static ASN1Sequence patchSoftwareEnforced(ASN1Sequence origSw,
                                                      boolean includeModuleHash,
                                                      boolean[] outHasModHash) {
        TreeMap<Integer, ASN1Encodable> tags = new TreeMap<>();
        if (origSw != null) {
            for (int i = 0; i < origSw.size(); i++) {
                ASN1Encodable item = origSw.getObjectAt(i);
                if (item instanceof ASN1TaggedObject) {
                    ASN1TaggedObject to = (ASN1TaggedObject) item;
                    int tagNo = to.getTagNo();
                    ASN1Primitive inner = to.getBaseObject().toASN1Primitive();
                    tags.put(tagNo, inner);
                }
            }
        }
        if (includeModuleHash && !tags.containsKey(724)) {
            byte[] modHash = getModuleHashBytes();
            if (modHash != null && modHash.length == 32) {
                tags.put(724, new DEROctetString(modHash));
            }
        }
        if (outHasModHash != null && outHasModHash.length > 0) {
            outHasModHash[0] = tags.containsKey(724);
        }
        ASN1EncodableVector out = new ASN1EncodableVector();
        for (Map.Entry<Integer, ASN1Encodable> e : tags.entrySet()) {
            out.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
        }
        return new DERSequence(out);
    }

    private static ASN1Sequence patchHardwareEnforced(ASN1Sequence origTee,
                                                      Map<Integer, byte[]> extraAttestIds) {
        TreeMap<Integer, ASN1Encodable> tags = new TreeMap<>();
        byte[] origVbk = null;
        byte[] origVbh = null;

        for (int i = 0; i < origTee.size(); i++) {
            ASN1Encodable item = origTee.getObjectAt(i);
            if (item instanceof ASN1TaggedObject) {
                ASN1TaggedObject to = (ASN1TaggedObject) item;
                int tagNo = to.getTagNo();
                // Tag 724 (MODULE_HASH) is softwareEnforced-only in KeyMint 4/5; never emit in teeEnforced
                if (tagNo == 724) {
                    continue;
                }
                ASN1Primitive inner = to.getBaseObject().toASN1Primitive();
                if (tagNo == 704 && inner instanceof ASN1Sequence) {
                    ASN1Sequence rot = (ASN1Sequence) inner;
                    if (rot.size() >= 1 && rot.getObjectAt(0) instanceof ASN1OctetString) {
                        origVbk = ((ASN1OctetString) rot.getObjectAt(0)).getOctets();
                        if (isNonZero32(origVbk)) {
                            sCachedHardwareVbk = origVbk;
                        }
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
        // Merge any requested ATTESTATION_ID_* tags (710-717, 723) if absent
        if (extraAttestIds != null) {
            for (Map.Entry<Integer, byte[]> e : extraAttestIds.entrySet()) {
                if (!tags.containsKey(e.getKey()) && e.getValue() != null && e.getValue().length > 0) {
                    tags.put(e.getKey(), new DEROctetString(e.getValue()));
                }
            }
        }

        ASN1EncodableVector out = new ASN1EncodableVector();
        for (Map.Entry<Integer, ASN1Encodable> e : tags.entrySet()) {
            out.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
        }
        return new DERSequence(out);
    }

    private static int buildKeyUsageBits(int[] purposes) {
        int bits = 0;
        if (purposes != null) {
            for (int p : purposes) {
                if (p == KM_PURPOSE_SIGN) bits |= KeyUsage.digitalSignature;
                else if (p == KM_PURPOSE_DECRYPT) bits |= KeyUsage.dataEncipherment;
                else if (p == KM_PURPOSE_WRAP_KEY) bits |= KeyUsage.keyEncipherment;
                else if (p == KM_PURPOSE_AGREE_KEY) bits |= KeyUsage.keyAgreement;
                else if (p == KM_PURPOSE_ATTEST_KEY) bits |= KeyUsage.keyCertSign;
            }
        }
        return bits != 0 ? bits : KeyUsage.digitalSignature;
    }

    /**
     * Sterile Clean Leaf Builder (mirrors TEESimulator-RS '!' Force-Generate AttestationBuilder +
     * CertificateGenerator around the REAL hardware TEE/StrongBox public key):
     * - Wraps the real hardware key's SPKI so all subsequent KeyStore createOperation()/sign()
     *   calls verify 100% cryptographically against the forged leaf.
     * - Emits ONLY standard AOSP KeyMint softwareEnforced & teeEnforced tags and ONLY KeyUsage +
     *   OID_KEY_ATTESTATION extensions — stripping any Qualcomm/Xiaomi/RKP extra tags or OIDs.
     * - Preserves caller CERTIFICATE_NOT_BEFORE / NOT_AFTER / SERIAL / SUBJECT without clamping
     *   notAfter down to issuer keybox expiry.
     */
    private static byte[] buildSterileLeaf(int callingUid, byte[] origLeafDer, byte[] fallbackPubKeyDer,
                                           KeyMaterial signer, byte[] challenge,
                                           int algorithm, int keySize, int ecCurve,
                                           int[] purposes, int[] digests, int[] paddings,
                                           int[] blockModes, boolean noAuthRequired, int requestedSecLevel,
                                           Map<Integer, byte[]> attestIds,
                                           long rsaPublicExponent, int[] mgfDigests,
                                           long certNotBeforeMs, long certNotAfterMs,
                                           byte[] certSerialBytes, byte[] certSubjectBytes,
                                           int extraFlags, long activeDateTime,
                                           long origExpireDateTime, long usageExpireDateTime,
                                           int usageCountLimit,
                                           int[] diagOut, String[] origDiagOut) {
        try {
            SubjectPublicKeyInfo spki = null;
            int secLvl = resolveEffectiveSecLevel(requestedSecLevel);
            int kmSecLvl = secLvl;
            int attestVer = getAttestVersion(secLvl);
            int kmVer = attestVer;

            byte[] origVbk = null;
            byte[] origVbh = null;
            ASN1Primitive origSwCreation = null;
            ASN1Primitive origSwAppId = null;
            ASN1Primitive origSwModHash = null;
            Map<Integer, ASN1Primitive> origTeeFallback = new TreeMap<>();
            BigInteger origSerial = null;
            X500Name origSubject = null;
            Date origNotBefore = null;
            Date origNotAfter = null;

            if (origLeafDer != null && origLeafDer.length > 0) {
                try {
                    X509CertificateHolder origHolder = new X509CertificateHolder(origLeafDer);
                    spki = origHolder.getSubjectPublicKeyInfo();
                    origSerial = origHolder.getSerialNumber();
                    origSubject = origHolder.getSubject();
                    origNotBefore = origHolder.getNotBefore();
                    origNotAfter = origHolder.getNotAfter();

                    StringBuilder dsb = new StringBuilder();
                    Extensions origExts = origHolder.getExtensions();
                    if (origExts != null) {
                        ASN1ObjectIdentifier[] oids = origExts.getExtensionOIDs();
                        if (oids != null && oids.length > 0) {
                            dsb.append("origExts=[");
                            for (int i = 0; i < oids.length; i++) {
                                if (i > 0) dsb.append(',');
                                dsb.append(oids[i].getId());
                            }
                            dsb.append(']');
                        }
                    }

                    Extension origAttestExt = origHolder.getExtension(OID_KEY_ATTESTATION);
                    if (origAttestExt != null) {
                        ASN1Sequence origKeyDesc = ASN1Sequence.getInstance(origAttestExt.getParsedValue());
                        if (origKeyDesc.size() >= 8) {
                            try {
                                int hwAttVer = ASN1Integer.getInstance(origKeyDesc.getObjectAt(0)).intValueExact();
                                if (hwAttVer > 0) attestVer = hwAttVer;
                            } catch (Throwable ignored) {}
                            try {
                                int hwAttSec = ASN1Enumerated.getInstance(origKeyDesc.getObjectAt(1)).intValueExact();
                                if (hwAttSec >= 1) secLvl = hwAttSec;
                            } catch (Throwable ignored) {}
                            try {
                                int hwKmVer = ASN1Integer.getInstance(origKeyDesc.getObjectAt(2)).intValueExact();
                                if (hwKmVer > 0) kmVer = hwKmVer;
                            } catch (Throwable ignored) {}
                            try {
                                int hwKmSec = ASN1Enumerated.getInstance(origKeyDesc.getObjectAt(3)).intValueExact();
                                if (hwKmSec >= 1) kmSecLvl = hwKmSec;
                            } catch (Throwable ignored) {}

                            ASN1Sequence swSeq = ASN1Sequence.getInstance(origKeyDesc.getObjectAt(6));
                            ASN1Sequence teeSeq = ASN1Sequence.getInstance(origKeyDesc.getObjectAt(7));
                            if (sequenceContainsTag(swSeq, 704) && !sequenceContainsTag(teeSeq, 704)) {
                                ASN1Sequence tmp = swSeq;
                                swSeq = teeSeq;
                                teeSeq = tmp;
                            }

                            if (dsb.length() > 0) dsb.append(' ');
                            dsb.append("origSw=[");
                            for (int i = 0; i < swSeq.size(); i++) {
                                ASN1Encodable item = swSeq.getObjectAt(i);
                                if (!(item instanceof ASN1TaggedObject)) continue;
                                ASN1TaggedObject to = (ASN1TaggedObject) item;
                                int tagNo = to.getTagNo();
                                if (i > 0) dsb.append(',');
                                dsb.append(tagNo);
                                ASN1Primitive inner = to.getBaseObject().toASN1Primitive();
                                if (tagNo == 701) origSwCreation = inner;
                                else if (tagNo == 709) origSwAppId = inner;
                                else if (tagNo == 724) origSwModHash = inner;
                            }
                            dsb.append("] origTee=[");
                            for (int i = 0; i < teeSeq.size(); i++) {
                                ASN1Encodable item = teeSeq.getObjectAt(i);
                                if (!(item instanceof ASN1TaggedObject)) continue;
                                ASN1TaggedObject to = (ASN1TaggedObject) item;
                                int tagNo = to.getTagNo();
                                if (i > 0) dsb.append(',');
                                dsb.append(tagNo);
                                ASN1Primitive inner = to.getBaseObject().toASN1Primitive();
                                if (tagNo == 704 && inner instanceof ASN1Sequence) {
                                    ASN1Sequence rot = (ASN1Sequence) inner;
                                    if (rot.size() >= 1 && rot.getObjectAt(0) instanceof ASN1OctetString) {
                                        origVbk = ((ASN1OctetString) rot.getObjectAt(0)).getOctets();
                                        if (isNonZero32(origVbk)) sCachedHardwareVbk = origVbk;
                                    }
                                    if (rot.size() >= 4 && rot.getObjectAt(3) instanceof ASN1OctetString) {
                                        origVbh = ((ASN1OctetString) rot.getObjectAt(3)).getOctets();
                                    }
                                } else if (tagNo == 1 || tagNo == 2 || tagNo == 3 || tagNo == 4
                                        || tagNo == 5 || tagNo == 6 || tagNo == 10 || tagNo == 200
                                        || tagNo == 203 || tagNo == 503) {
                                    origTeeFallback.put(tagNo, inner);
                                }
                            }
                            dsb.append(']');
                        }
                    }
                    if (origDiagOut != null && origDiagOut.length > 0 && dsb.length() > 0) {
                        origDiagOut[0] = dsb.toString();
                    }
                } catch (Throwable ignored) {}
            }

            if (spki == null && fallbackPubKeyDer != null && fallbackPubKeyDer.length > 0) {
                spki = SubjectPublicKeyInfo.getInstance(fallbackPubKeyDer);
            }
            if (spki == null) {
                return null;
            }

            // 1. Clean softwareEnforced (strictly sorted by tag number, matching AttestationBuilder.kt)
            TreeMap<Integer, ASN1Encodable> swTags = new TreeMap<>();
            if ((extraFlags & 64) != 0) swTags.put(7, DERNull.INSTANCE); // CALLER_NONCE
            if (activeDateTime != Long.MIN_VALUE) swTags.put(400, new ASN1Integer(activeDateTime));
            if (origExpireDateTime != Long.MIN_VALUE) swTags.put(401, new ASN1Integer(origExpireDateTime));
            if (usageExpireDateTime != Long.MIN_VALUE) swTags.put(402, new ASN1Integer(usageExpireDateTime));
            if (usageCountLimit > 0) swTags.put(405, new ASN1Integer(usageCountLimit));
            if ((extraFlags & 32) != 0) swTags.put(509, DERNull.INSTANCE); // UNLOCKED_DEVICE_REQUIRED
            swTags.put(701, origSwCreation != null ? origSwCreation : new ASN1Integer(System.currentTimeMillis()));
            if (origSwAppId != null) {
                swTags.put(709, origSwAppId);
            } else {
                byte[] appIdDer = buildAttestationApplicationId(callingUid);
                if (appIdDer != null) {
                    swTags.put(709, new DEROctetString(appIdDer));
                }
            }
            if (attestVer >= 400) {
                if (origSwModHash != null) {
                    swTags.put(724, origSwModHash);
                } else {
                    byte[] modHash = getModuleHashBytes();
                    if (modHash != null && modHash.length == 32) {
                        swTags.put(724, new DEROctetString(modHash));
                    }
                }
            }
            if (diagOut != null && diagOut.length >= 2) {
                diagOut[0] = attestVer;
                diagOut[1] = swTags.containsKey(724) ? 1 : 0;
            }

            // 2. Clean teeEnforced (ONLY standard AOSP KeyMint tags, zero Qualcomm/RKP stray tags!)
            TreeMap<Integer, ASN1Encodable> teeTags = new TreeMap<>();
            if (purposes != null && purposes.length > 0) teeTags.put(1, intArrayToDerSet(purposes));
            else if (origTeeFallback.containsKey(1)) teeTags.put(1, origTeeFallback.get(1));

            if (algorithm > 0) teeTags.put(2, new ASN1Integer(algorithm));
            else if (origTeeFallback.containsKey(2)) teeTags.put(2, origTeeFallback.get(2));

            if (keySize > 0) teeTags.put(3, new ASN1Integer(keySize));
            else if (origTeeFallback.containsKey(3)) teeTags.put(3, origTeeFallback.get(3));

            if (blockModes != null && blockModes.length > 0) teeTags.put(4, intArrayToDerSet(blockModes));
            else if (origTeeFallback.containsKey(4)) teeTags.put(4, origTeeFallback.get(4));

            if (digests != null && digests.length > 0) teeTags.put(5, intArrayToDerSet(digests));
            else if (origTeeFallback.containsKey(5)) teeTags.put(5, origTeeFallback.get(5));

            if (paddings != null && paddings.length > 0) teeTags.put(6, intArrayToDerSet(paddings));
            else if (origTeeFallback.containsKey(6)) teeTags.put(6, origTeeFallback.get(6));

            if (algorithm == KM_ALG_EC) {
                int resolvedCurve = ecCurve;
                if (resolvedCurve < 0) {
                    if (origTeeFallback.containsKey(10)) {
                        teeTags.put(10, origTeeFallback.get(10));
                    } else {
                        if (keySize == 224) resolvedCurve = 0;
                        else if (keySize == 384) resolvedCurve = 2;
                        else if (keySize == 521) resolvedCurve = 3;
                        else resolvedCurve = 1;
                        teeTags.put(10, new ASN1Integer(resolvedCurve));
                    }
                } else {
                    teeTags.put(10, new ASN1Integer(resolvedCurve));
                }
            } else if (algorithm == KM_ALG_RSA) {
                if (rsaPublicExponent > 0L) teeTags.put(200, new ASN1Integer(rsaPublicExponent));
                else if (origTeeFallback.containsKey(200)) teeTags.put(200, origTeeFallback.get(200));
                else teeTags.put(200, new ASN1Integer(65537L));

                if (attestVer >= 100) {
                    if (mgfDigests != null && mgfDigests.length > 0) teeTags.put(203, intArrayToDerSet(mgfDigests));
                    else if (origTeeFallback.containsKey(203)) teeTags.put(203, origTeeFallback.get(203));
                }
            }

            if ((extraFlags & 1) != 0 && attestVer >= 3) teeTags.put(303, DERNull.INSTANCE); // ROLLBACK_RESISTANCE
            if ((extraFlags & 2) != 0 && attestVer >= 4) teeTags.put(305, DERNull.INSTANCE); // EARLY_BOOT_ONLY
            if (noAuthRequired || origTeeFallback.containsKey(503)) teeTags.put(503, DERNull.INSTANCE);
            if ((extraFlags & 4) != 0) teeTags.put(506, DERNull.INSTANCE); // ALLOW_WHILE_ON_BODY
            if ((extraFlags & 8) != 0 && attestVer >= 3) teeTags.put(507, DERNull.INSTANCE); // TRUSTED_USER_PRESENCE
            if ((extraFlags & 16) != 0 && attestVer >= 3) teeTags.put(508, DERNull.INSTANCE); // TRUSTED_CONFIRMATION

            teeTags.put(702, new ASN1Integer(0)); // origin = KM_ORIGIN_GENERATED
            teeTags.put(704, buildRootOfTrust(origVbk, origVbh));
            teeTags.put(705, new ASN1Integer(getOsVersionInt()));
            int[] patchInts = getActivePatchInts();
            if (patchInts[0] > 0) teeTags.put(706, new ASN1Integer(patchInts[0]));
            if (patchInts[1] > 0) {
                teeTags.put(718, new ASN1Integer(patchInts[1]));
                teeTags.put(719, new ASN1Integer(patchInts[1]));
            }
            if (attestIds != null) {
                for (Map.Entry<Integer, byte[]> e : attestIds.entrySet()) {
                    if (e.getKey() == 723 && attestVer < 300) continue;
                    if (e.getValue() != null && e.getValue().length > 0) {
                        teeTags.put(e.getKey(), new DEROctetString(e.getValue()));
                    }
                }
            }

            ASN1EncodableVector swVec = new ASN1EncodableVector();
            for (Map.Entry<Integer, ASN1Encodable> e : swTags.entrySet()) {
                swVec.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
            }
            ASN1EncodableVector teeVec = new ASN1EncodableVector();
            for (Map.Entry<Integer, ASN1Encodable> e : teeTags.entrySet()) {
                teeVec.add(new DERTaggedObject(true, e.getKey(), e.getValue()));
            }

            ASN1EncodableVector descVec = new ASN1EncodableVector();
            descVec.add(new ASN1Integer(attestVer));
            descVec.add(new ASN1Enumerated(secLvl));
            descVec.add(new ASN1Integer(kmVer));
            descVec.add(new ASN1Enumerated(kmSecLvl));
            descVec.add(new DEROctetString(challenge != null ? challenge : new byte[0]));
            descVec.add(new DEROctetString(new byte[0])); // uniqueId
            descVec.add(new DERSequence(swVec));
            descVec.add(new DERSequence(teeVec));

            // 3. Clean X.509 header fields matching TEESimulator-RS CertificateGenerator.kt (NO issuer clamping!)
            BigInteger serial = null;
            if (certSerialBytes != null && certSerialBytes.length > 0) {
                try {
                    BigInteger parsed = new BigInteger(certSerialBytes);
                    if (parsed.signum() > 0) serial = parsed;
                } catch (Throwable ignored) {}
            }
            if (serial == null && origSerial != null && origSerial.signum() > 0) serial = origSerial;
            if (serial == null) serial = BigInteger.ONE;

            X500Name subjectDn = null;
            if (certSubjectBytes != null && certSubjectBytes.length > 0) {
                try { subjectDn = X500Name.getInstance(certSubjectBytes); } catch (Throwable ignored) {}
            }
            if (subjectDn == null && origSubject != null) subjectDn = origSubject;
            if (subjectDn == null) subjectDn = new X500Name("CN=Android Keystore Key");

            Date notBefore = (certNotBeforeMs != Long.MIN_VALUE)
                    ? new Date(certNotBeforeMs)
                    : (origNotBefore != null ? origNotBefore : new Date(0L));
            Date notAfter = (certNotAfterMs != Long.MIN_VALUE)
                    ? new Date(certNotAfterMs)
                    : (origNotAfter != null ? origNotAfter : new Date(UNDEFINED_NOT_AFTER_MS));

            X509v3CertificateBuilder builder = new X509v3CertificateBuilder(
                    signer.issuerHolder.getSubject(),
                    serial,
                    notBefore,
                    notAfter,
                    subjectDn,
                    spki);

            // 4. Clean X.509 extensions: ONLY KeyUsage (+ BasicConstraints if ATTEST_KEY) + OID_KEY_ATTESTATION
            boolean isAttestKey = hasPurpose(purposes, KM_PURPOSE_ATTEST_KEY);
            if (isAttestKey) {
                builder.addExtension(Extension.basicConstraints, true, new BasicConstraints(true));
                builder.addExtension(Extension.keyUsage, true, new KeyUsage(KeyUsage.keyCertSign));
            } else {
                builder.addExtension(Extension.keyUsage, true, new KeyUsage(buildKeyUsageBits(purposes)));
            }
            builder.addExtension(OID_KEY_ATTESTATION, false, new DERSequence(descVec));

            String sigAlg = signer.isEc ? "SHA256withECDSA" : "SHA256withRSA";
            ContentSigner contentSigner = new JcaContentSignerBuilder(sigAlg).build(signer.privateKey);
            return builder.build(contentSigner).getEncoded();
        } catch (Throwable t) {
            Log.w(TAG, "buildSterileLeaf failed: " + t.getMessage());
            return null;
        }
    }

    private static byte[] extractSpkiKeyId(SubjectPublicKeyInfo spki) {
        if (spki == null) return null;
        try {
            if (spki.getPublicKeyData() != null) {
                byte[] pubBytes = spki.getPublicKeyData().getBytes();
                if (pubBytes != null && pubBytes.length > 0) {
                    return MessageDigest.getInstance("SHA-1").digest(pubBytes);
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static byte[] extractSubjectKeyId(X509CertificateHolder holder) {
        if (holder == null) return null;
        try {
            Extensions exts = holder.getExtensions();
            if (exts != null) {
                SubjectKeyIdentifier ski = SubjectKeyIdentifier.fromExtensions(exts);
                if (ski != null && ski.getKeyIdentifier() != null && ski.getKeyIdentifier().length > 0) {
                    return ski.getKeyIdentifier();
                }
            }
            return extractSpkiKeyId(holder.getSubjectPublicKeyInfo());
        } catch (Throwable ignored) {}
        return null;
    }

    private static byte[] getModuleHashBytes() {
        byte[] cached = sCachedModuleHash;
        if (cached != null) return cached;
        if (sModuleHashChecked) return null;
        sModuleHashChecked = true;
        try {
            byte[] cbor = KeyStore2.getInstance().getSupplementaryAttestationInfo(Tag.MODULE_HASH);
            if (cbor != null && cbor.length > 0) {
                byte[] hash = sha256Bytes(cbor);
                if (hash != null && hash.length == 32) {
                    sCachedModuleHash = hash;
                    Log.i(TAG, "Cached KeyMint 4 MODULE_HASH (" + bytesToHex(hash).substring(0, 12) + "...)");
                    return hash;
                }
            }
        } catch (Throwable t) {
            Log.d(TAG, "getSupplementaryAttestationInfo(MODULE_HASH) unavailable: " + t.getMessage());
        }
        return null;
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
                    Signature[] sigs = (si != null) ? si.getSigningCertificateHistory() : null;
                    if ((sigs == null || sigs.length == 0) && si != null) {
                        sigs = si.getApkContentsSigners();
                    }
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

    private static void ensureSyncedVbmetaDigestProp() {
        byte[] stock = hexTo32Bytes(SystemProperties.get("ro.boot.vbmeta.digest", ""));
        if (isNonZero32(stock)) {
            return;
        }
        byte[] existing = hexTo32Bytes(SystemProperties.get(PROP_VBMETA_DIGEST, ""));
        if (isNonZero32(existing)) {
            return;
        }
        byte[] derived = sha256Bytes(("FrameworkForge:vbh:" + Build.FINGERPRINT).getBytes(StandardCharsets.UTF_8));
        if (isNonZero32(derived)) {
            setPropSafe(PROP_VBMETA_DIGEST, bytesToHex(derived));
        }
    }

    private static DERSequence buildRootOfTrust(byte[] origVbk, byte[] origVbh) {
        // VerifiedBootKey priority (matches AlwaysStrong / TEESimulator-RS AndroidDeviceUtils):
        //   1. ro.boot.vbmeta.public_key_digest (real verified boot key digest published by bootloader)
        //   2. non-zero origVbk from hardware TEE leaf
        //   3. cached hardware verifiedBootKey
        //   4. deterministic fallback hash
        byte[] vbk = hexTo32Bytes(SystemProperties.get("ro.boot.vbmeta.public_key_digest", ""));
        String vbkSrc = "prop";
        if (!isNonZero32(vbk)) {
            if (isNonZero32(origVbk)) {
                vbk = origVbk;
                vbkSrc = "hw";
            } else if (isNonZero32(sCachedHardwareVbk)) {
                vbk = sCachedHardwareVbk;
                vbkSrc = "cache";
            } else {
                vbk = sha256Bytes(("FrameworkForge:vbk:" + Build.BOARD + ":" + Build.DEVICE).getBytes(StandardCharsets.UTF_8));
                vbkSrc = "synth";
            }
        }
        sLastVbkSource = vbkSrc;

        byte[] vbh = hexTo32Bytes(SystemProperties.get("ro.boot.vbmeta.digest", ""));
        if (!isNonZero32(vbh)) {
            vbh = hexTo32Bytes(SystemProperties.get(PROP_VBMETA_DIGEST, ""));
            if (!isNonZero32(vbh)) {
                vbh = isNonZero32(origVbh)
                        ? origVbh
                        : sha256Bytes(("FrameworkForge:vbh:" + Build.FINGERPRINT).getBytes(StandardCharsets.UTF_8));
                if (isNonZero32(vbh)) {
                    setPropSafe(PROP_VBMETA_DIGEST, bytesToHex(vbh));
                }
            }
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
        return (Build.VERSION.SDK_INT >= 26) ? (Build.VERSION.SDK_INT - 20) * 10000 : 170000;
    }

    /**
     * Resolves KeyMint attestation/keymaster version per security level (1=TEE "default", 2=StrongBox "strongbox")
     * from VINTF manifests (including /apex/* fragments) with Android 17 / SDK 37 = 500 fallback
     * (matches AlwaysStrong / TEESimulator-RS v6.1.0 PR #73).
     */
    private static int getAttestVersion(int securityLevel) {
        boolean isStrongBox = (securityLevel == 2);
        int cached = isStrongBox ? sCachedSbKmVer : sCachedTeeKmVer;
        if (cached > 0) return cached;

        int vintfVer = readVintfKeyMintVersion(isStrongBox ? "strongbox" : "default");
        int resolved = (vintfVer > 0) ? vintfVer : fallbackAttestVersionForSdk(Build.VERSION.SDK_INT);
        if (isStrongBox) sCachedSbKmVer = resolved;
        else sCachedTeeKmVer = resolved;
        Log.i(TAG, "Resolved KeyMint version for " + (isStrongBox ? "strongbox" : "default")
                + ": " + resolved + (vintfVer > 0 ? " (vintf)" : " (sdk=" + Build.VERSION.SDK_INT + ")"));
        return resolved;
    }

    private static int fallbackAttestVersionForSdk(int sdk) {
        if (sdk >= 37) return 500; // Android 17 / KeyMint 5.0
        if (sdk == 36) return 400; // Android 16 / KeyMint 4.0
        if (sdk >= 34) return 300; // Android 14-15 / KeyMint 3.0
        if (sdk == 33) return 200; // Android 13 / KeyMint 2.0
        if (sdk >= 31) return 100; // Android 12 / KeyMint 1.0
        return 4;                  // Keymaster 4.1
    }

    private static int readVintfKeyMintVersion(String targetInstance) {
        int best = -1;
        Map<String, File> files = new LinkedHashMap<>();
        for (String dirPath : VINTF_MANIFEST_DIRS) {
            File dir = new File(dirPath);
            if (!dir.isDirectory()) continue;
            File[] listed = dir.listFiles((d, name) -> name.toLowerCase(Locale.US).endsWith(".xml"));
            if (listed != null) {
                for (File f : listed) files.put(f.getAbsolutePath(), f);
            }
        }
        for (String filePath : VINTF_MANIFEST_FILES) {
            File f = new File(filePath);
            if (f.isFile()) files.put(f.getAbsolutePath(), f);
        }
        try {
            File apexRoot = new File("/apex");
            File[] apexDirs = apexRoot.listFiles(File::isDirectory);
            if (apexDirs != null) {
                for (File apexDir : apexDirs) {
                    File vintfDir = new File(apexDir, "etc/vintf");
                    if (!vintfDir.isDirectory()) continue;
                    File[] listed = vintfDir.listFiles((d, name) -> name.toLowerCase(Locale.US).endsWith(".xml"));
                    if (listed != null) {
                        for (File f : listed) files.put(f.getAbsolutePath(), f);
                    }
                }
            }
        } catch (Throwable ignored) {}

        DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
        for (File f : files.values()) {
            try {
                Document doc = dbf.newDocumentBuilder().parse(f);
                Element root = doc.getDocumentElement();
                if (root == null) continue;
                NodeList children = root.getChildNodes();
                for (int i = 0; i < children.getLength(); i++) {
                    Node n = children.item(i);
                    if (!(n instanceof Element) || !"hal".equals(n.getNodeName())) continue;
                    Element hal = (Element) n;
                    String halName = firstDirectChildText(hal, "name");
                    if (!"android.hardware.security.keymint".equals(halName)) continue;
                    if (!halHasKeyMintInstance(hal, targetInstance)) continue;
                    List<String> versions = allDirectChildTexts(hal, "version");
                    if (versions.isEmpty()) {
                        // libvintf default: AIDL <hal> without <version> declares version 1 (100)
                        if (100 > best) best = 100;
                    } else {
                        for (String v : versions) {
                            try {
                                int aidlVer = Integer.parseInt(v.trim());
                                if (aidlVer > 0 && aidlVer * 100 > best) {
                                    best = aidlVer * 100;
                                }
                            } catch (NumberFormatException ignored) {}
                        }
                    }
                }
            } catch (Throwable ignored) {}
        }
        return best;
    }

    private static boolean halHasKeyMintInstance(Element hal, String targetInstance) {
        for (String fq : allDirectChildTexts(hal, "fqname")) {
            String stripped = fq.contains("::") ? fq.substring(fq.indexOf("::") + 2) : fq;
            int slash = stripped.indexOf('/');
            if (slash > 0) {
                String iface = stripped.substring(0, slash).trim();
                String inst = stripped.substring(slash + 1).trim();
                if ("IKeyMintDevice".equals(iface) && targetInstance.equals(inst)) {
                    return true;
                }
            }
        }
        NodeList children = hal.getChildNodes();
        for (int i = 0; i < children.getLength(); i++) {
            Node n = children.item(i);
            if (!(n instanceof Element) || !"interface".equals(n.getNodeName())) continue;
            Element ifaceEl = (Element) n;
            if (!"IKeyMintDevice".equals(firstDirectChildText(ifaceEl, "name"))) continue;
            for (String inst : allDirectChildTexts(ifaceEl, "instance")) {
                if (targetInstance.equals(inst)) return true;
            }
        }
        return false;
    }

    private static String firstDirectChildText(Element parent, String tag) {
        NodeList children = parent.getChildNodes();
        for (int i = 0; i < children.getLength(); i++) {
            Node n = children.item(i);
            if (n instanceof Element && tag.equals(n.getNodeName())) {
                String t = n.getTextContent();
                if (t != null && !t.trim().isEmpty()) return t.trim();
            }
        }
        return "";
    }

    private static List<String> allDirectChildTexts(Element parent, String tag) {
        List<String> out = new ArrayList<>();
        NodeList children = parent.getChildNodes();
        for (int i = 0; i < children.getLength(); i++) {
            Node n = children.item(i);
            if (n instanceof Element && tag.equals(n.getNodeName())) {
                String t = n.getTextContent();
                if (t != null && !t.trim().isEmpty()) out.add(t.trim());
            }
        }
        return out;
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

    private static int resolveEffectiveSecLevel(int requestedSecLevel) {
        return (requestedSecLevel == 2) ? 2 : 1;
    }

    private static int detectIssuerSecurityLevel(X509CertificateHolder holder) {
        if (holder == null || holder.getSubject() == null) {
            return ISSUER_SEC_UNSPECIFIED;
        }
        try {
            String dn = holder.getSubject().toString();
            if (dn == null || dn.isEmpty()) return ISSUER_SEC_UNSPECIFIED;
            for (String part : dn.split(",")) {
                String norm = part.trim().toUpperCase(Locale.US);
                if ("O=STRONGBOX".equals(norm)) {
                    return ISSUER_SEC_STRONGBOX;
                }
                if ("O=TEE".equals(norm)) {
                    return ISSUER_SEC_TEE;
                }
            }
        } catch (Throwable ignored) {}
        return ISSUER_SEC_UNSPECIFIED;
    }

    private static boolean isUidEligibleForAttestation(int uid) {
        if (uid < 10000) return false; // Never spoof system_server / root / phone / Settings
        int appId = uid % 100000;
        if (appId >= 90000 && appId <= 99999) {
            // Isolated services (bindIsolatedService) have no PackageManager mapping; allow for Domain.GRANT parity
            return SystemProperties.getBoolean(PROP_TEE_ALL_APPS, true);
        }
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
                    km.issuerSecurityLevel = detectIssuerSecurityLevel(firstHolder);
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
