# Complete FrameworkForgePatcher Guide (Beginner to Advanced)

A practical, end-to-end guide for setting up and running **FrameworkForgePatcher v2.1.3** on an **Android 17 / HyperOS 4 (ARM64 / `aarch64`)** device directly in **Termux** — covering the mandatory Termux environment setup required to rebuild **`Settings.apk`** cleanly, choosing between **Default Pure-JAR Rootless** (non-RKP devices) and **`--native`** (modern RKP / StrongBox / KeyMint 3+ devices), a complete reference of **all 9 modular features** and **CLI flags**, ready-to-use build recipes, installation & verification steps, and troubleshooting.

---

## 1. Overview

**FrameworkForgePatcher** is a modular Python binary patcher (`patcher.py`) for Android 17 / HyperOS 4 system files offering **two Play Integrity attestation modes** — a **Pure-JAR, rootless-ready default** (zero background daemons, zero `init.rc`, zero SELinux CIL policies, and zero `resetprop` binaries) and a one-flag **`--native`** stack (`TEESimulator-RS` + global `resetprop`):

1. **Play Integrity (`DEVICE` / `STRONG`) & Play Store Certification**:
   - **Framework Spoofing (`pif`)**: `NativeSpoofHook` (`framework.jar` + `libnativespoof.so`) delivering PIFork-aligned `first_api_level` handling (`ro.board.first_api_level <= 32`, model-accurate `ro.product.first_api_level` & `DEVICE_INITIAL_SDK_INT`), Play Store fingerprint-only spoofing, rootless Java/JNI Verified Boot & bootloader property spoofing (`green` / `locked` / `enforcing`, partition `build.tags`/`build.type`, isolated processes & `com.google.android.gsf`), KeyStore2 Vault IPC client hooks, Google Photos Pixel XL unlimited backup, and per-app device profiles.
   - **Rootless In-SystemServer Keybox Vault (`keybox-vault`) — *Default for Non-RKP Devices***: Runs directly inside `system_server` (`services.jar` `classes5.dex`, hooked via `ActivityManagerService.onTransact('_KBV')` and `finishBooting()`). Stores `/data/system/keybox.xml` at `0600 system:system` so private keys never leave `system_server`, synthesizes sterile/resigned X.509 hardware attestation chains, and performs **AlwaysStrong mirror + live Google CRL** validation & auto-fetching on boot and daily.
   - **Native Settings UI (`spoof-ui`)**: Built-in **Spoofing & integrity** menu inside stock **Settings**, featuring **Auto-fetch keybox**, **Fetch keybox** (with live Google CRL validation), official 23-model Google Pixel Canary/Beta fetcher, custom `pif.json`/`pif.prop` & `keybox.xml` importers, initial SDK toggle, TEE auto-target toggle, and per-app profile manager.
2. **Complete `FLAG_SECURE` & Screen-Capture Bypass (`flag-secure`)** — 12 coordinated hooks across `framework.jar`, `services.jar`, and `miui-services.jar` allowing screenshots and screen recording in protected apps (default `ON` on boot, toggleable in Settings). The *Disable secure window flag* preference is **only injected into `Settings.apk` when `flag-secure` is included** in the build.
3. **CN HyperOS Notification Fix (`notif-core`, `powerkeeper`, `notif-ui`)** — keeps FCM/GMS push services alive without altering the stock CN HyperOS UI (`ro.miui.build.region=cn`).
4. **Native Attestation & Global BootProps Stack (`teesim`, `boot-props`) — `--native` *(Required for RKP / KeyMint 3+ Devices)*** — enabled in one flag via `--native` (aliases `--legacy`, `--legacy-daemon`), or granularly via `--with-teesim`, `--with-boot-props`, or `--only`.

### Choosing the Right Mode for Your Device (Default Rootless vs `--native`)

> **IMPORTANT — Modern RKP / KeyMint 3+ Devices Require `--native`:**
>
> | Device Hardware Profile | How to Check (`getprop`) | Example Devices | Required Mode for Play Protect Certified |
> | :--- | :--- | :--- | :--- |
> | **Non-RKP / KeyMint <= 2** (launched on Android <= 12, no StrongBox / no RKP) | `ro.product.first_api_level <= 32` | POCO F3 (`alioth`), POCO F4 (`munch`), POCO F4 GT (`ingres`), POCO X4 GT (`xaga`), Xiaomi 12 / 12 Pro / 12S / 12T Pro (`cupid`/`zeus`/`diting`), Redmi K40 / K50 series, and other Android <= 12 launch devices | **Default (Pure-JAR Rootless)** (`--mode spoof` / `--mode both`) |
> | **Modern RKP / StrongBox / KeyMint 3–5** (launched on Android 13+) | `ro.product.first_api_level >= 33` or `ro.vendor.api_level >= 33` / `202404+` | POCO F5 / F5 Pro (`marble`/`mondrian`), POCO F6 / F6 Pro (`peridot`/`vermeer`), POCO F7 / F7 Pro / F7 Ultra (`onyx`/`zorn`/`miro`), POCO X6 Pro / X7 Pro (`duchamp`/`rodin`), Xiaomi 13 / 14 / 15 series (`fuxi`/`houji`/`dada`), Redmi K60 / K70 / K80 & Turbo 3 / 4 series, and other Android 13+ launch devices | **`--native`** *(aliases: `--legacy`, `--legacy-daemon`)* — **mandatory for Certified** |
>
> **Why?** On Android 13+ launch devices with **RKP (Remote Key Provisioning), StrongBox, and KeyMint 3/4/5**, Play Integrity / DroidGuard enforces modern hardware-backed verification that communicates directly with the native `/system/bin/keystore2` Binder service (including `KeyMetadata.authorizations` in `keystore2`'s database) and checks global Verified Boot properties outside the Java/ART framework layer. Because `keybox-vault` and `[PROP-VIRT]` cannot intercept direct C++ `keystore2` transactions or create/delete global system properties, these devices remain at `MEETS_BASIC_INTEGRITY` in default mode and **require `--native` (`TEESimulator-RS` + global `resetprop`)** to pass **Certified (`MEETS_DEVICE_INTEGRITY`)**.

Build outputs are ready for **three deployment methods out of the box**:
- **Flashable Root Module ZIP** (`out/FrameworkForge_<mode>[_native]_module.zip`, built by default) — install systemlessly via **KernelSU / APatch / Magisk** (safe even on read-only EROFS partitions).
- **1-Tap Flashable TWRP / OrangeFox Recovery ZIP** (`out/FrameworkForge_<mode>[_native]_twrp.zip`, built by default) — installs directly into RW `/system` & `/system_ext` with automatic backup + `rollback_rom_patches.sh` (works **100% rootless** for default Pure-JAR builds!).
- **Direct Partition Scripts & ROM Kitchen Deployment** (`out/apply_rom_patches.sh`, `out/rollback_rom_patches.sh`, and `--kitchen-dir`) — for ROM porters and maintainers.

---

## 2. Mandatory Termux Setup (Required for `Settings.apk` Builds)

> **IMPORTANT**: Completing this section is essential so rebuilding `Settings.apk` (~175 MB) succeeds without resource or out-of-memory errors. You only need to run this **once** on a fresh Termux install (or re-run **Step 2.3** if `pkg upgrade` overwrites `aapt2`).

### Prerequisites
- An **ARM64 (`aarch64`)** device running **HyperOS 4 (Android 17)**.
- Latest **Termux** from **F-Droid** or **GitHub Releases** *(do not use the outdated Play Store version)*.
- **Root access** (**KernelSU / APatch / Magisk**) for pulling stock system files (if not extracted from a ROM image on PC) and flashing a root module ZIP.
- At least **2–3 GB of free storage** (and >= 2 GB free RAM) for decompiling and rebuilding `Settings.apk`.

### 2.1 Update Termux & Grant Storage Permission
```bash
pkg update && pkg upgrade -y
termux-setup-storage
```
*(Tap **Allow** when prompted for storage permission.)*

### 2.2 Install Required Packages
```bash
pkg install -y python git unzip apktool aapt
```
Package roles:
- `python` — runs `patcher.py`.
- `git` — repository management.
- `unzip` — archive integrity verification (`unzip -tq`).
- `apktool` — decompiles and rebuilds `.dex` and `.apk` files (automatically pulls in `openjdk-21` and `aapt2`).
- `aapt` — provides the **`zipalign`** binary required at the final stage of `Settings.apk` packaging.

### 2.3 Replace Termux `aapt2` with a Patched ARM64 Binary *(Required!)*

**Why is this mandatory?**  
Termux's upstream AOSP `aapt2` **rejects** inline animated drawable entries prefixed with `$$...` in Android 17 `Settings.apk`, failing with:
```text
W: error: resource 'drawable/$$...' has invalid entry name '$$...'
```
Replace `$PREFIX/bin/aapt2` with a patched ARM64 `aapt2` binary that accepts `$` / `$$` resource names:

```bash
# 1. Back up Termux's original aapt2 first
cp "$PREFIX/bin/aapt2" "$PREFIX/bin/aapt2.orig"

# 2A. If your device has HyperHT (/data/local/HyperHT/usr/bin/apktool.bin):
su -c 'cat /data/local/HyperHT/usr/bin/apktool.bin' > "$PREFIX/tmp/hyperht_apktool.jar"
unzip -p "$PREFIX/tmp/hyperht_apktool.jar" prebuilt/linux/aapt2 > "$PREFIX/bin/aapt2"
chmod 755 "$PREFIX/bin/aapt2"
rm -f "$PREFIX/tmp/hyperht_apktool.jar"

# 2B. OR if you do NOT have HyperHT:
#     Download a patched ARM64 (aarch64) aapt2 binary (e.g., from ReVanced/aapt2
#     or an Android ARM64 Apktool release), save it to /sdcard/Download/aapt2_arm64_patched,
#     then install it:
# cp /sdcard/Download/aapt2_arm64_patched "$PREFIX/bin/aapt2"
# chmod 755 "$PREFIX/bin/aapt2"

# 3. Verify aapt2 works
aapt2 version
```

> **Note:** Never execute a binary directly from `/data/local/...` inside Termux, as SELinux will block execution (`Permission denied`). Copying via shell redirection (`>`) ensures Termux owns the file with the proper SELinux context.

### 2.4 Increase `apktool` Java Heap Limit to 2 GB *(Required for ~175 MB `Settings.apk`!)*

Termux's default `apktool` wrapper allocates only `1024M`, which frequently hits `java.lang.OutOfMemoryError` while linking `Settings.apk` resources. Increase it to `2048M`:

```bash
sed -i 's/-Xmx1024M/-Xmx2048M/' "$PREFIX/bin/apktool"
grep "Xmx" "$PREFIX/bin/apktool"
```
Confirm the output shows `-Xmx2048M`.

### 2.5 Install Your ROM's Stock `framework-res.apk` into `apktool` *(Required!)*

Install the stock Android 17 / HyperOS 4 `framework-res.apk` so `apktool` resolves all ROM-specific framework resources accurately:

```bash
su -c 'cat /system/framework/framework-res.apk' > "$PREFIX/tmp/framework-res.apk"
apktool if "$PREFIX/tmp/framework-res.apk"
rm -f "$PREFIX/tmp/framework-res.apk"
```
Expected output:
```text
I: Framework installed to: /data/data/com.termux/files/home/.local/share/apktool/framework/1.apk
```

### 2.6 Verify All Tools Are Ready
```bash
python3 --version
java -version
apktool --version
aapt2 version
zipalign 2>&1 | head -n 2
ls -lh ~/.local/share/apktool/framework/1.apk
```

---

## 3. Complete Guide to All 9 Modular Features (`--list-features`)

`patcher.py` provides **9 independent, composable features**: **7 Pure-JAR rootless default features** plus **2 native stack features (`teesim`, `boot-props`)** enabled via `--native` (required on modern RKP / StrongBox / KeyMint 3+ devices).

### Feature Matrix & Required Inputs

| Feature | Included in Preset | Description | Stock Files Needed in `rom_targets/` | Primary Outputs |
| :--- | :--- | :--- | :--- | :--- |
| **`pif`** | `spoof`, `both` | Framework spoofing (`NativeSpoofHook` in `framework.jar` + `libnativespoof.so`): PIFork-aligned GMS DroidGuard spoofing, Play Store fingerprint-only spoofing, rootless Java/JNI Verified Boot & bootloader prop spoofing, KeyStore2 Vault IPC client hooks, Google Photos Pixel XL unlimited backup, and per-app profiles. | `framework.jar` | `out/framework.jar`, `out/libnativespoof.so` |
| **`keybox-vault`** | `spoof`, `both` *(disabled by `--native`)* | **Rootless In-SystemServer Keybox Vault** injected into `services.jar` (`classes5.dex` + AMS `onTransact('_KBV')` & `finishBooting()`): `0600 system:system` `/data/system/keybox.xml` vault, sterile/resigned X.509 attestation leaf builder, and AlwaysStrong mirror + live Google CRL boot/daily auto-fetcher (**0 daemons, 0 `init.rc`, 0 SELinux CIL**; for non-RKP / KeyMint <= 2 devices). | `services.jar` | `out/services.jar` |
| **`flag-secure`** | `spoof`, `both` | Complete `FLAG_SECURE` & screen-capture bypass (12 hooks across `SurfaceView`, `SurfaceControl`, `ScreenCapture`, `WindowState`, `WindowManagerService`, and HyperOS `WindowManagerServiceImpl.notAllowCaptureDisplay`/`onSecureChangedListener`, all `default=true`). Controls conditional injection of the *Disable secure window flag* toggle in `Settings.apk`. | `framework.jar`, `services.jar`, `miui-services.jar` | `out/framework.jar`, `out/services.jar`, `out/miui-services.jar` |
| **`spoof-ui`** | `spoof`, `both` | Injects the **Spoofing & integrity** screen into *Settings → Additional settings* (master & target switches, conditional `flag-secure` toggle, official 23-model Pixel Canary/Beta fetcher, **Auto-fetch keybox** & **Fetch keybox** with Google CRL check, custom `pif.json`/`keybox.xml` import, SDK/TEE toggles, per-app spoof manager). | `Settings.apk` | `out/Settings.apk` |
| **`notif-core`** | `notif`, `both` | Fixes delayed notifications on CN HyperOS ROMs (Greeze/Aurogon, WakePath, AutoStart, JobScheduler, and Recents swipe push-process protection). | `miui-services.jar` | `out/miui-services.jar` |
| **`powerkeeper`** | `notif`, `both` | Lifts GMS background network and Doze restrictions inside `PowerKeeper.apk`. | `PowerKeeper.apk` | `out/PowerKeeper.apk` |
| **`notif-ui`** | `notif`, `both` | Injects the **CN notification fix** preference screen into *Settings → Notifications & status bar*. | `Settings.apk` | `out/Settings.apk` |
| **`teesim`** | `--native` *(or `--with-teesim`)* | *[Native stack]* External **TEESimulator-RS** + `teesim_sync` daemon stack injecting directly into `/system/bin/keystore2` via `/system_ext` or root module. **Required (together with `boot-props`) for Certified on modern RKP / StrongBox / KeyMint 3+ devices (`first_api_level >= 33`).** | *(None — bundled under `teesim/`)* | `out/system_ext/etc/teesim/*`, `lib64/{libTEESimulator.so,libcertgen.so}`, `init.teesim.rc`, SELinux CIL |
| **`boot-props`** | `--native` *(or `--with-boot-props`)* | *[Native stack]* Standalone `resetprop` + dual-stage `bootprops_spoof.sh` + `init.bootprops.rc` / `init.secureboot.rc` for global native/C-level Verified Boot & bootloader property spoofing across every process. **Required (together with `teesim`) on RKP / StrongBox / KeyMint 3+ devices.** | *(None — bundled under `teesim/`)* | `out/system_ext/bin/{resetprop,bootprops_spoof.sh}`, `init.bootprops.rc`, SELinux CIL |

### How Default Pure-JAR Rootless (`pif` + `keybox-vault` + `spoof-ui`) Works Together

1. **`pif` (`framework.jar` + `libnativespoof.so`)**:
   - Spoofs the chosen Pixel profile in `com.google.android.gms.unstable` (DroidGuard) with PIFork-compatible API levels: when **Spoof initial SDK (`<= 32`)** is ON, `ro.board.first_api_level` is capped to `32` while `ro.product.first_api_level` and `Build.VERSION.DEVICE_INITIAL_SDK_INT` match the chosen Pixel model's real launch SDK (`32` for Pixel 6a, `33` for Pixel 7/7a/Fold/Tablet, `34` for Pixel 8/9, `35` for Pixel 9a/10a, `36` for Pixel 10, `37` for Pixel 11), and `ro.board.api_level` remains stock.
   - Inside `com.android.vending` (Play Store), applies **fingerprint-only** spoofing (`Build.FINGERPRINT`) so banned port ROM fingerprints are bypassed without breaking Play Store device certification.
   - Spoofs Verified Boot & bootloader properties (`ro.boot.verifiedbootstate=green`, `ro.boot.vbmeta.device_state=locked`, `ro.boot.flash.locked=1`, `ro.boot.veritymode=enforcing`) directly inside Java `SystemProperties` & native `libnativespoof.so` with an O(1) fast-path for non-target processes.
   - Hooks `KeyStoreSecurityLevel.generateKey`, `KeyStore2.getKeyEntry`, `KeyStore2.updateSubcomponent`, and `AndroidKeyStoreSpi.engineGetCertificateChain` to request hardware attestation chains from `KeyboxVaultService` over Binder IPC (`'_KBV'`).
2. **`keybox-vault` (`services.jar`)**:
   - Runs natively inside `system_server` (`UID 1000`) — **no root daemon, no `init.rc`, no SELinux policy edits**.
   - Locks `/data/system/keybox.xml` to `0600 system:system` so untrusted apps and GMS can never read private keys.
   - Builds synthetic X.509 attestation leaf certificates (`buildSyntheticLeaf`) or resigns existing leaf certificates (`resignLeafHack`) using the vaulted EC/RSA keybox chain and active security patch date (`persist.sys.spoof.patch`).
   - On `finishBooting()` and every 24 hours thereafter (when **Auto-fetch keybox** is enabled), validates the active keybox's X.509 certificates and checks their serial numbers against Google's live CRL (`https://android.googleapis.com/attestation/status`); if missing, revoked, expired, or superseded, automatically downloads and verifies a fresh keybox from the AlwaysStrong mirror (`evoker.qzz.io`).
3. **`spoof-ui` (`Settings.apk`)**:
   - Communicates directly with `KeyboxVaultService` over Binder IPC (`'_KBV'`) for **Fetch keybox**, **Import keybox**, **Clear keybox**, and live status display (validity + CRL status).
   - Conditionally includes or omits the **Disable secure window flag** toggle at build time based on whether `flag-secure` is enabled.

---

## 4. Complete CLI Flag Reference (`patcher.py`)

### A. Feature Selection & Presets

| Flag | Default | Description & Usage |
| :--- | :--- | :--- |
| `-h`, `--help` | — | Display CLI help and exit. |
| `--list-features` | — | Print all 9 modular features with descriptions and exit. |
| `--mode {both,spoof,notif}` | `both` | Choose a Pure-JAR rootless preset bundle:<br>• `both` = **7 Pure-JAR features** (`pif, keybox-vault, flag-secure, spoof-ui, notif-core, powerkeeper, notif-ui`)<br>• `spoof` = **4 Pure-JAR spoofing features** (`pif, keybox-vault, flag-secure, spoof-ui`)<br>• `notif` = **3 CN notification features** (`notif-core, powerkeeper, notif-ui`) |
| `--spoof-only` | `False` | Shorthand alias for `--mode spoof`. |
| `--notif-only` | `False` | Shorthand alias for `--mode notif`. |
| `--only <list>` / `--features <list>` | — | Enable **only** the comma-separated features listed (overrides `--mode`).<br>Example: `--only pif,keybox-vault,spoof-ui` or `--only teesim,boot-props`. |
| `--skip <list>` / `--disable <list>` | — | Exclude specific comma-separated features from the chosen `--mode`.<br>Example: `--mode spoof --skip flag-secure`. |
| `--no-pif` | `False` | Disable `pif`. |
| `--no-keybox-vault` | `False` | Disable `keybox-vault` in `services.jar`. |
| `--no-flag-secure` | `False` | Disable `flag-secure` *(skips `miui-services.jar`, skips `FLAG_SECURE` patches in `framework.jar`/`services.jar`, and omits the **Disable secure window flag** toggle from `Settings.apk`)*. |
| `--no-spoof-ui` | `False` | Disable `Settings.apk` spoofing UI injection. |
| `--native` *(aliases: `--legacy`, `--legacy-daemon`)* | `False` | **One-flag switch to native stack** (required for **RKP / StrongBox / KeyMint 3+ devices**, `first_api_level >= 33`): enables `teesim` + `boot-props`, automatically disables `keybox-vault` to prevent conflicts, and exports `FrameworkForge_<mode>_native_{module,twrp}.zip`. |
| `--with-teesim` | `False` | Granular opt-in for native `teesim` (`TEESimulator-RS` + `teesim_sync` daemon). |
| `--with-boot-props` | `False` | Granular opt-in for global `boot-props` (`resetprop` + `init.bootprops.rc`, can also be combined with `keybox-vault`). |
| `--no-teesim` | `False` | Explicitly exclude `teesim`. |
| `--no-boot-props` | `False` | Explicitly exclude `boot-props`. |
| `--no-notif-core` | `False` | Disable CN notification patches in `miui-services.jar`. |
| `--no-powerkeeper` | `False` | Disable `PowerKeeper.apk` patching. |
| `--no-notif-ui` | `False` | Disable `Settings.apk` CN notification UI injection. |

### B. Input, Output, SELinux & ROM Kitchen Paths

| Flag | Default | Description & Usage |
| :--- | :--- | :--- |
| `--input-dir <dir>` | `./rom_targets` | Directory containing stock ROM inputs (`framework.jar`, `services.jar`, `Settings.apk`, `miui-services.jar`, `PowerKeeper.apk`). |
| `--output-dir <dir>` | `./out` | Destination directory for build outputs. *(Automatically disables kitchen deployment unless `--deploy` is also passed.)* |
| `--system-ext-dir <dir>` | *(auto-detect)* | *(Only used with `--native` / `--with-teesim` / `--with-boot-props`)* Stock `/system_ext` root path for merging SELinux CIL / `file_contexts` / `init.secureboot.rc`. |
| `--skip-secilc` | `False` | *(Only used with `--native` / `--with-teesim` / `--with-boot-props`)* Skip `/system/bin/secilc` SELinux policy check (useful when cross-building on a non-Android host). |
| `--kitchen-dir <dir>` | `../hos_4dash`, `../hos4_dash` | Target ROM kitchen directory for deployment (repeatable). Copies patched artifacts, cleans stale oat/vdex, and registers `fs_config` / `file_contexts` entries. |
| `--no-deploy` | `False` | **Recommended in Termux**: skip automatic deployment to ROM kitchen directories. |
| `--deploy` | `False` | Force deployment to `--kitchen-dir` even when using a custom `--output-dir`. |

### C. Flashable Exporters (KernelSU / APatch / Magisk Module ZIP & TWRP / OrangeFox ZIP)

By default, every build automatically generates **both** flashable ZIPs in `out/` alongside conditional `apply_rom_patches.sh` & `rollback_rom_patches.sh`:

| Flag | Default | Description & Usage |
| :--- | :--- | :--- |
| `--export-module` | `True` *(default)* | Export flashable **KernelSU / APatch / Magisk** systemless module ZIP (`FrameworkForge_<mode>_module.zip`) with `kam.toml`, `customize.sh`, `post-fs-data.sh`, `service.sh`, `action.sh`, and `uninstall.sh`. *(Pure-JAR builds contain zero daemons and zero `sepolicy.rule`!)* |
| `--export-twrp` | `True` *(default)* | Export 1-tap **TWRP / OrangeFox** direct-partition recovery ZIP (`FrameworkForge_<mode>_twrp.zip`) with automatic A/B slot detection, EROFS/RO safety check, automatic backup, and persistent `rollback_rom_patches.sh`. |
| `--no-export` | `False` | Skip exporting **both** ZIPs (produces raw patched files + `apply_rom_patches.sh` / `rollback_rom_patches.sh` only). |
| `--no-module-zip` | `False` | Skip exporting `*_module.zip` (still builds `*_twrp.zip`). |
| `--no-twrp-zip` | `False` | Skip exporting `*_twrp.zip` (still builds `*_module.zip`). |
| `--pack-only` | `False` | **Time-saver (~15s):** skips rebuilding JARs/APKs and immediately repacks existing outputs in `out/` into fresh `apply/rollback` scripts + both ZIPs. |
| `--module-zip <path.zip>` | `out/FrameworkForge_<mode>[_native]_module.zip` | Custom output path for the root module ZIP. |
| `--twrp-zip <path.zip>` | `out/FrameworkForge_<mode>[_native]_twrp.zip` | Custom output path for the TWRP/OrangeFox recovery ZIP. |
| `--module-id <id>` | `frameworkforge_patcher` | Override `id=` in `module.prop` and `kam.toml`. |
| `--module-name <name>` | `FrameworkForge HyperOS Patcher` | Override `name=` displayed in your root manager. |
| `--module-version <ver>` | `v2.1.3` | Override `version=` in `module.prop` and TWRP installer banner. |
| `--module-author <author>` | `jefino9488` | Override `author=` in `module.prop`. |

---

## 5. Cloning the Repository & Preparing `rom_targets/`

```bash
cd ~
git clone https://github.com/Gurinbone/FrameworkForgePatcher.git
cd FrameworkForgePatcher
mkdir -p rom_targets
```

### Pull Stock Files Directly from Your Running ROM
Copy only the stock binaries needed for the features you plan to build:

- **Pure-JAR Spoofing + KeyboxVault + Settings UI (without `flag-secure`)**:
  ```bash
  su -c 'cat /system/framework/framework.jar' > rom_targets/framework.jar
  su -c 'cat /system/framework/services.jar' > rom_targets/services.jar
  su -c 'cat /system_ext/priv-app/Settings/Settings.apk' > rom_targets/Settings.apk
  ```
- **Additional file if enabling `flag-secure`** *(included by default in `--mode spoof` & `--mode both`)*:
  ```bash
  su -c 'cat /system_ext/framework/miui-services.jar' > rom_targets/miui-services.jar
  ```
- **Additional files if enabling CN Notification Fix (`notif-core` & `powerkeeper`)**:
  ```bash
  su -c 'cat /system_ext/framework/miui-services.jar' > rom_targets/miui-services.jar
  su -c 'cat /system_ext/app/PowerKeeper/PowerKeeper.apk' > rom_targets/PowerKeeper.apk
  ```

### Fixing Permissions (If Copied via File Manager / Root Explorer)
Files copied with a root explorer or from `/sdcard` often keep `root` or `media_rw` (`0660`) ownership, causing `PermissionError` in Termux. Normalize ownership and permissions with:

```bash
su -c "chown -R $(id -u):$(id -g) rom_targets out 2>/dev/null || true; chmod 644 rom_targets/*"
ls -lh rom_targets/
```

---

## 6. Ready-to-Use Command Recipes

Always run from the repository root:
```bash
cd ~/FrameworkForgePatcher
```

### Recipe 1 — Full Pure-JAR Rootless Spoofing + `FLAG_SECURE` (`pif + keybox-vault + flag-secure + spoof-ui`)
Requires `framework.jar`, `services.jar`, `miui-services.jar`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode spoof --no-deploy
```
- **Outputs**: `out/FrameworkForge_spoof_module.zip` (KSU/APatch/Magisk), `out/FrameworkForge_spoof_twrp.zip` (TWRP/OrangeFox rootless), `out/apply_rom_patches.sh`, `out/rollback_rom_patches.sh` (5 ROM files, 0 daemons, 0 SELinux rules)
- **Settings UI**: Includes the *Disable secure window flag* toggle (`default=ON`).

### Recipe 2 — Pure-JAR Spoofing WITHOUT `flag-secure` (`pif + keybox-vault + spoof-ui`)
Requires only `framework.jar`, `services.jar`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode spoof --no-flag-secure --no-deploy
```
- **Outputs**: Both `module.zip` and `twrp.zip` with 4 ROM files (`miui-services.jar` untouched)
- **Settings UI**: Automatically **omits** the *Disable secure window flag* toggle.

### Recipe 3 — All 7 Default Pure-JAR Features Combined (`--mode both`)
Requires `framework.jar`, `services.jar`, `miui-services.jar`, `PowerKeeper.apk`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode both --no-deploy
```
- **Outputs**: `out/FrameworkForge_both_module.zip` + `out/FrameworkForge_both_twrp.zip`

### Recipe 4 — CN Notification Fix Only (`notif-core + powerkeeper + notif-ui`)
Requires `miui-services.jar`, `PowerKeeper.apk`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode notif --no-deploy
```
- **Outputs**: `out/FrameworkForge_notif_module.zip` + `out/FrameworkForge_notif_twrp.zip`

### Recipe 5 — Pure-JAR Spoofing + Optional Global `boot-props` (`resetprop`)
Keep `keybox-vault` and add native C-level global bootloader property spoofing:
```bash
python3 patcher.py --mode spoof --with-boot-props --no-deploy
```

### Recipe 6 — Modern RKP / StrongBox / KeyMint 3+ Devices (`--native` = `teesim` + `boot-props`, auto-disables `keybox-vault`)
**Required for Play Protect Certified** on devices launching on **Android 13+ (`first_api_level >= 33` / `ro.vendor.api_level >= 33`, e.g. POCO F5/F6/F7, POCO X6 Pro/X7 Pro, Xiaomi 13/14/15 series, Redmi K60/K70/K80 & Turbo 3/4 series)** that use RKP / StrongBox / KeyMint 3–5. Runs native `TEESimulator-RS` inside `/system/bin/keystore2` alongside global `resetprop` (`bootprops_spoof.sh`):
```bash
# Spoof + Settings UI using native stack (exports FrameworkForge_spoof_native_{module,twrp}.zip)
python3 patcher.py --mode spoof --native --no-deploy

# Spoof WITHOUT flag-secure using native stack (requires only framework.jar & Settings.apk in rom_targets/)
python3 patcher.py --mode spoof --no-flag-secure --native --no-deploy

# Full spoof + CN notification fix using native stack
python3 patcher.py --mode both --native --no-deploy

# Or standalone teesim + boot-props only (no rom_targets/ needed, ~2 seconds)
python3 patcher.py --only teesim,boot-props --no-deploy --module-zip out/TEESim_BootProps_module.zip --twrp-zip out/TEESim_BootProps_twrp.zip
```
*(Note: `--legacy` and `--legacy-daemon` remain fully supported as backwards-compatible aliases for `--native`.)*

### Recipe 7 — 1-Tap Rootless Direct Installation via TWRP / OrangeFox (No Root Required!)
Every build produces **`out/FrameworkForge_<mode>_twrp.zip`** automatically:
1. Copy `out/FrameworkForge_spoof_twrp.zip` to `/sdcard/Download/`.
2. Reboot to **TWRP / OrangeFox Recovery** -> **Install** -> select `FrameworkForge_spoof_twrp.zip` -> swipe to flash.
   - Automatically detects active A/B slot, checks RW access (fails safely without modifying anything if the ROM partition is read-only EROFS), backs up original files + saves `rollback_rom_patches.sh` to `/sdcard/FrameworkForge_backup/`, installs all selected files, cleans stale OAT/VDEX & dalvik/package caches, and sets SELinux contexts.
3. Reboot — works **100% unrooted** for default Pure-JAR builds (on non-RKP / `first_api_level <= 32` devices)!
4. To undo anytime from TWRP Terminal: `sh /sdcard/FrameworkForge_backup/rollback_rom_patches.sh`.

### Recipe 8 — Instant ZIP Repack (`--pack-only`) or Single-ZIP Export
Repack existing files in `out/` into both ZIPs in ~15 seconds without rebuilding, or skip one ZIP to save space:
```bash
# Repack both module.zip & twrp.zip from existing out/
python3 patcher.py --mode spoof --pack-only

# Build only module.zip OR only twrp.zip OR raw files only
python3 patcher.py --mode spoof --no-deploy --no-twrp-zip
python3 patcher.py --mode spoof --no-deploy --no-module-zip
python3 patcher.py --mode spoof --no-deploy --no-export
```

### Recipe 9 — Automated Deployment to a ROM Kitchen
```bash
python3 patcher.py --mode both --no-export --kitchen-dir /path/to/rom_kitchen
# Or offline via apply_rom_patches.sh:
sh out/apply_rom_patches.sh /path/to/rom_kitchen/system/system /path/to/rom_kitchen/system_ext
```

---

## 7. Build Verification & Installation

### 7.1 Verify Outputs Before Flashing *(Recommended)*
```bash
cd ~/FrameworkForgePatcher
ls -lh out/
zipalign -c -p 4 out/Settings.apk && echo "Settings.apk zipalign OK"
unzip -tq out/framework.jar && echo "framework.jar OK"
unzip -tq out/services.jar && echo "services.jar OK"
[ -f out/miui-services.jar ] && unzip -tq out/miui-services.jar && echo "miui-services.jar OK"
unzip -tq out/FrameworkForge_spoof_module.zip && echo "Module ZIP OK"
unzip -tq out/FrameworkForge_spoof_twrp.zip && echo "TWRP ZIP OK"
sh -n out/apply_rom_patches.sh && sh -n out/rollback_rom_patches.sh && echo "Partition scripts OK"

# Confirm whether Disable secure window flag toggle matches your build flags
aapt2 dump xmltree out/Settings.apk --file res/xml/device_spoof_pif_settings.xml | grep "disable_secure_window" || echo "flag-secure toggle omitted (expected for --no-flag-secure)"
```
Confirm every integrity check prints **OK** with zero errors.

### 7.2 Flash the Module ZIP in KernelSU / APatch / Magisk
1. Copy the module ZIP to `/sdcard/Download/`:
   ```bash
   cp out/FrameworkForge_spoof_module.zip /sdcard/Download/
   ```
2. Open **KernelSU / APatch / Magisk** -> **Modules** -> **Install from storage** -> select `FrameworkForge_spoof_module.zip`.
   - `customize.sh` automatically shadows stale `.odex`/`.vdex`/`.art` caches for patched JARs/APKs and disables conflicting third-party `tricky_store` / `AlwaysStrong` modules when bundling keybox attestation.
3. **Reboot** the device.

### 7.3 Post-Reboot Configuration
Open **Settings -> Additional settings -> Spoofing & integrity**:
1. Ensure **Enable spoofing** (Master switch) is enabled.
2. Enable **Google Play Services**, **Google Play Store**, and **Google Photos** as desired.
   - *(If built with `flag-secure`, **Disable secure window flag** is enabled by default right after boot and can be toggled ON/OFF anytime.)*
3. Under **Device profile**:
   - By default, **Active profile** starts at **`None (Stock)`** (your real device fingerprint is untouched until you pick or import a profile).
   - Tap **Fetch official Pixel profile** to pick the latest **Android Canary** or **Android Beta** fingerprint across 23 Pixel models (Pixel 6a through Pixel 11), **or** tap **Active profile** to import a custom `.json`/`.prop` file.
   - Leave **Spoof initial SDK (`<= 32`)** enabled (default) for PIFork-compatible certification on Pixel 6a, Pixel 7+, and newer models.
4. Under **Hardware keystore**:
   - Keep **Auto-fetch keybox** ON (default) so `KeyboxVaultService` automatically validates your keybox against Google's live CRL on boot and every 24 hours, fetching a replacement if missing or revoked.
   - Tap **Fetch keybox** to immediately download, X.509-verify, and CRL-check the latest keybox from the AlwaysStrong mirror — **or** tap **Attestation keybox** to import your own custom `keybox.xml`. Changes take effect **immediately without a reboot**.
   - Toggle **Auto-target all user apps (TEE)** depending on whether you want all installed user apps + core Google packages attested, or only core + explicitly configured apps.
5. Clear **Google Play Store** app data once when switching device models so Play Store refreshes its certification status.

### 7.4 Runtime Health Check After Reboot

**Default Pure-JAR Rootless (`keybox-vault`) Health Check:**
```bash
su -c '
echo "=== KeyboxVault & NativeSpoof logs ==="
logcat -d | grep -E "KeyboxVault|NativeSpoof" | tail -n 20
echo "=== Vaulted keybox permissions (expected 0600 system:system) ==="
ls -la /data/system/keybox.xml 2>/dev/null || echo "No keybox installed yet (tap Fetch keybox in Settings)"
echo "=== Spoof & KeyboxVault properties ==="
getprop | grep "persist.sys.spoof"
'
```
Healthy indicators:
- `logcat` shows `KeyboxVault: SystemServer KeyboxVault initialized (...)`.
- `/data/system/keybox.xml` exists with permissions `-rw-------` (`1000:1000` / `system:system`).
- `persist.sys.spoof.keybox_status` reports `valid` after fetching/importing a keybox, and `KeyboxVault: Attested uid=...` appears when running Play Integrity / Key Attestation checks.
- Zero extra background daemon processes running.

*(If built with `--native` / `--with-teesim` / `--with-boot-props`, check `ps -AZ | grep -E "TEESimulator|supervisor|teesim_sync"`, `grep libTEESimulator /proc/$(pidof keystore2)/maps`, and `getprop ro.boot.verifiedbootstate`.)*

---

## 8. Troubleshooting

| Symptom / Error | Root Cause | Proper Fix |
| :--- | :--- | :--- |
| `W: error: resource 'drawable/$$...' has invalid entry name '$$...'` | `$PREFIX/bin/aapt2` is still stock Termux `aapt2` (or was overwritten by `pkg upgrade`). | Re-run **Step 2.3** to install the patched ARM64 `aapt2`. |
| `java.lang.OutOfMemoryError: Java heap space` while rebuilding `Settings.apk` | `apktool` heap limit is still `1024M`. | Run `sed -i 's/-Xmx1024M/-Xmx2048M/' "$PREFIX/bin/apktool"` (**Step 2.4**) and ensure >= 2 GB free RAM. |
| `FileNotFoundError: .../rom_targets/services.jar` on `--mode spoof` | Starting in v2.0, `keybox-vault` is ON by default in `--mode spoof` and patches `services.jar`. | Pull `/system/framework/services.jar` into `rom_targets/services.jar` (**Section 5**), pass `--native` (for modern RKP / KeyMint 3+ devices — disables `keybox-vault`), or pass `--no-keybox-vault`. |
| `PermissionError` reading `rom_targets/` or writing `out/` | Files were copied via root explorer or `/sdcard` with non-Termux ownership. | Run `su -c "chown -R $(id -u):$(id -g) rom_targets out && chmod 644 rom_targets/*"`. |
| `zipalign: command not found` | The `aapt` package is not installed in Termux. | Run `pkg install -y aapt`. |
| `Settings.apk` crashes or fails to load after flashing | `Settings.apk` is rebuilt with `--copy-original` (preserving original `META-INF` without re-signing), which requires system APK signature verification to be disabled in the ROM. | Ensure your ROM disables APK signature verification (e.g., `services.jar` patch or CorePatch) and wipe `/data/system/package_cache/*`. |
| `KeyboxVault` shows offline / CRL check failed right after boot | Network wasn't ready yet when `finishBooting()` ran, or mirror/Google CRL is unreachable. | `KeyboxVaultService` automatically retries up to 3 times (every 5 minutes); you can also tap **Fetch keybox** manually once online. |
| *Disable secure window flag* toggle not visible in Settings | Built with `--no-flag-secure` or `--skip flag-secure` (working as intended). | Rebuild without `--no-flag-secure` (with `miui-services.jar` in `rom_targets/`) to include `flag-secure` and its toggle. |
| Stays `MEETS_BASIC_INTEGRITY` / Uncertified on a newer RKP device (`first_api_level >= 33`, KeyMint 3–5 / StrongBox, e.g. POCO F5/F6/F7, Xiaomi 13/14/15, Redmi K60/K70/K80) using default mode | Modern Android 13+ launch devices with RKP / StrongBox / KeyMint 3+ invoke native C++ `keystore2` paths and global boot-prop checks that bypass Java `framework.jar` / `keybox-vault`. | Rebuild with **`--native`** (`python3 patcher.py --mode spoof --native --no-deploy`, or add `--no-flag-secure`), which enables both native `TEESimulator-RS` and global `resetprop` (`bootprops_spoof.sh`). |
| Play Store stays Uncertified after flashing in KernelSU | System-mount metamodule (`meta-overlayfs` / `Hybrid Mount`) is inactive, keybox is revoked/missing, or Play Store cached an old verdict. | Confirm your KernelSU metamodule is active, tap **Fetch keybox** (or import an unrevoked `keybox.xml`), keep **Spoof initial SDK (`<= 32`)** ON, clear **Google Play Store** data, and reboot. |
| Restore original Termux `aapt2` | — | Run `cp "$PREFIX/bin/aapt2.orig" "$PREFIX/bin/aapt2"`. |

---

## Credits & License

Licensed under the [FrameworkForgePatcher License](../LICENSE) (Copyright (c) 2026 **Jefino9488** — `https://github.com/Jefino9488/FrameworkForgePatcher`): any use, fork, or ROM/module redistribution is non-commercial and must retain attribution to **Jefino9488**.
