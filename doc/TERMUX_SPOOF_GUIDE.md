# Complete FrameworkForgePatcher Guide (Beginner to Advanced)

A practical, end-to-end guide for setting up and running **FrameworkForgePatcher** on an **Android 17 / HyperOS 4 (ARM64 / `aarch64`)** device directly in **Termux** — covering the mandatory Termux environment setup required to rebuild **`Settings.apk`** cleanly, a complete reference of **all 8 modular features** and **CLI flags**, ready-to-use command recipes, installation & verification steps, and troubleshooting.

---

## 1. Overview

**FrameworkForgePatcher** is a modular Python binary patcher (`patcher.py`) for Android 17 / HyperOS 4 system files that provides:

1. **Play Integrity (`DEVICE` / `STRONG`) & Play Store Certification WITHOUT Zygisk** — combining four coordinated layers:
   - **Framework Spoofing (`pif`)**: `Build` fields, PIFork-aligned `first_api_level` handling (`ro.board.first_api_level <= 32`, model-accurate `ro.product.first_api_level` & `DEVICE_INITIAL_SDK_INT`), Play Store fingerprint-only spoofing, Google Photos Pixel XL backup, per-app profiles, and native property virtualization (`libnativespoof.so`) inside `framework.jar`.
   - **Native Settings UI (`spoof-ui`)**: Built-in **Spoofing & integrity** menu inside stock **Settings**, including an official Google Pixel Canary/Beta profile fetcher, custom `pif.json`/`pif.prop` & `keybox.xml` importers, initial SDK toggle, TEE target toggle, and per-app profile manager.
   - **Hardware Key Attestation (`teesim` / `TEESimulator-RS`)**: Non-Zygisk, zero-`/data/adb` `keystore2` attestation stack with a native C `teesim_sync` daemon (`inotify` + `__system_property_wait` futex) that bridges Settings UI changes directly to `/data/system/teesim/`.
   - **Bootloader / Verified Boot Props (`boot-props`)**: Global bootloader & Verified Boot property spoofing (`green`, `locked`, `enforcing`) via standalone `resetprop` and init overrides.
2. **Complete `FLAG_SECURE` & Screen-Capture Bypass (`flag-secure`)** — allows screenshots and screen recording in protected apps (banking, DRM, incognito, etc.), toggleable from Settings.
3. **CN HyperOS Notification Fix (`notif-core`, `powerkeeper`, `notif-ui`)** — keeps FCM/GMS push services alive without altering the stock CN HyperOS UI (`ro.miui.build.region=cn`).

Build outputs can be deployed in **three ways**:
- **Flashable Root Module ZIP** (`--export-module`) — install directly via **KernelSU / APatch / Magisk**.
- **Direct `/system_ext` Partition Integration** — apply `out/apply_system_ext.sh` directly to `/system_ext` (no root module required for `teesim` & `boot-props`).
- **Automated ROM Kitchen Deployment** (`--kitchen-dir`) — for ROM porters and maintainers.

---

## 2. Mandatory Termux Setup (Required for `Settings.apk` Builds)

> **IMPORTANT**: Completing this section is essential so rebuilding `Settings.apk` (~175 MB) succeeds without resource or out-of-memory errors. You only need to run this **once** on a fresh Termux install (or re-run **Step 2.3** if `pkg upgrade` overwrites `aapt2`).

### Prerequisites
- An **ARM64 (`aarch64`)** device running **HyperOS 4 (Android 17)**.
- Latest **Termux** from **F-Droid** or **GitHub Releases** *(do not use the outdated Play Store version)*.
- **Root access** (**KernelSU / APatch / Magisk**) for copying protected system files and flashing the generated module.
- At least **2–3 GB of free storage** (and ≥ 2 GB free RAM) for decompiling and rebuilding `Settings.apk`.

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

## 3. Complete Guide to All 8 Modular Features (`--list-features`)

`patcher.py` provides **8 independent, composable features**. You can combine them via presets or pick only the exact subset you need.

### Feature Matrix & Required Inputs

| Feature | Included in Preset | Description | Stock Files Needed in `rom_targets/` | Primary Outputs |
| :--- | :--- | :--- | :--- | :--- |
| **`pif`** | `spoof`, `both` | Device identity spoofing (`NativeSpoofHook` in `framework.jar` + native property virtualization via `libnativespoof.so`): PIFork-aligned GMS DroidGuard spoofing, Play Store fingerprint-only spoofing, Google Photos Pixel XL unlimited backup, and per-app profiles. | `framework.jar` | `out/framework.jar`, `out/libnativespoof.so` |
| **`spoof-ui`** | `spoof`, `both` | Injects the **Spoofing & integrity** screen into *Settings → Additional settings* (master & target switches, official Pixel Canary/Beta fetcher with 23-device picker, custom `pif.json`/`keybox.xml` import, initial SDK toggle, TEE auto-target toggle, per-app spoof manager). | `Settings.apk` | `out/Settings.apk` |
| **`teesim`** | `spoof`, `both` | **Hardware Key Attestation (`TEESimulator-RS`)** with no Zygisk and zero `/data/adb` dependency. Includes the native `teesim_sync` daemon bridging Settings UI changes (`/data/user_de/0/com.android.settings/files/` & `/data/system/`) to `/data/system/teesim/`. | *(None — all prebuilts are bundled under `teesim/`)* | `out/system_ext/etc/teesim/*`, `out/system_ext/lib64/libcertgen.so`, `init.teesim.rc`, SELinux CIL |
| **`boot-props`** | `spoof`, `both` | Spoofs bootloader & Verified Boot properties globally (`green`, `locked`, `flash.locked=1`, `enforcing`, `release-keys`, `user`, `vbmeta.digest`) and silences `TEESimulator` log tags. | *(None — all prebuilts are bundled under `teesim/`)* | `out/system_ext/bin/{resetprop,bootprops_spoof.sh}`, `init.bootprops.rc`, `init.secureboot.rc`, SELinux CIL |
| **`flag-secure`** | `spoof`, `both` | Full `FLAG_SECURE` & screen-capture restriction bypass across framework, `WindowManagerService`, and HyperOS `WindowManagerServiceImpl` (controlled by the *Disable secure window flag* toggle in Settings). | `framework.jar`, `services.jar`, `miui-services.jar` *(recommended)* | `out/framework.jar`, `out/services.jar`, `out/miui-services.jar` |
| **`notif-core`** | `notif`, `both` | Fixes delayed notifications on CN HyperOS ROMs (Greeze/Aurogon, WakePath, AutoStart, JobScheduler, and Recents swipe push-process protection). | `miui-services.jar` | `out/miui-services.jar` |
| **`powerkeeper`** | `notif`, `both` | Lifts GMS background network and Doze restrictions inside `PowerKeeper.apk`. | `PowerKeeper.apk` | `out/PowerKeeper.apk` |
| **`notif-ui`** | `notif`, `both` | Injects the **CN notification fix** preference screen into *Settings → Notifications & status bar*. | `Settings.apk` | `out/Settings.apk` |

### How `pif` + `spoof-ui` + `teesim` + `boot-props` Work Together (Zero Zygisk)

1. **`pif` (`framework.jar` + `libnativespoof.so`)**:
   - Spoofs the selected Pixel profile in `com.google.android.gms.unstable` (DroidGuard) using PIFork-compatible API levels: when **Spoof initial SDK (`<= 32`)** is ON, `ro.board.first_api_level` is capped to `32` while `ro.product.first_api_level` and `Build.VERSION.DEVICE_INITIAL_SDK_INT` match the chosen Pixel model's real launch SDK (`32` for Pixel 6a, `33` for Pixel 7/7a/Fold/Tablet, `34` for Pixel 8/9, `35` for Pixel 9a/10a, `36` for Pixel 10, `37` for Pixel 11), and `ro.board.api_level` stays untouched stock.
   - Inside `com.android.vending` (Play Store), applies **fingerprint-only** spoofing (`Build.FINGERPRINT`) so banned port ROM fingerprints are bypassed without breaking Play Store device certification checks.
   - Uses an O(1) fast-path for all non-target processes.
2. **`spoof-ui` (`Settings.apk`)**:
   - Provides a native UI to fetch live Google Pixel Canary/Beta profiles, import custom `pif.json`/`pif.prop` and `keybox.xml` files, toggle SDK spoofing and TEE auto-targeting, and manage per-app spoof profiles.
   - Writes Settings-managed payloads into SELinux-safe app storage and bumps `persist.sys.spoof.sync_seq` to wake `teesim_sync` instantly.
3. **`teesim` (`TEESimulator-RS` + `teesim_sync` + native `supervisor`)**:
   - When you import a keybox in Settings, `teesim_sync` wakes via kernel futex (`__system_property_wait`) / `inotify`, copies it to `/data/system/teesim/keybox.xml` (`0600 root:root`), locks `/data/system/keybox.xml` to `0640 system:system` (readable by Settings UI, unreadable by GMS so `NativeSpoofHook` passes hardware attestation straight through), and cleans up `/data/local/tmp/keybox.xml`.
   - `TEESimulator-RS` injects into `keystore2` and generates a valid hardware-backed attestation certificate chain for GMS, Play Store, and target apps — **100% without Zygisk or `/data/adb`**.
   - Whenever you fetch/import/clear a PIF profile or toggle **Auto-target all user apps (TEE)**, `teesim_sync` automatically updates `/data/system/teesim/security_patch.txt` and `/data/system/teesim/target.txt` in real time.
4. **`boot-props`**:
   - Ensures all system processes observe `ro.boot.verifiedbootstate=green`, `ro.boot.vbmeta.device_state=locked`, `ro.boot.flash.locked=1`, and `ro.boot.veritymode=enforcing`.

---

## 4. Complete CLI Flag Reference (`patcher.py`)

### A. Feature Selection & Presets

| Flag | Default | Description & Usage |
| :--- | :--- | :--- |
| `-h`, `--help` | — | Display CLI help and exit. |
| `--list-features` | — | Print all 8 modular features with descriptions and exit. |
| `--mode {both,spoof,notif}` | `both` | Choose a preset feature bundle:<br>• `both` = **all 8 features** (`pif, flag-secure, spoof-ui, teesim, boot-props, notif-core, powerkeeper, notif-ui`)<br>• `spoof` = **5 spoofing features** (`pif, flag-secure, spoof-ui, teesim, boot-props`)<br>• `notif` = **3 CN notification features** (`notif-core, powerkeeper, notif-ui`) |
| `--spoof-only` | `False` | Shorthand alias for `--mode spoof`. |
| `--notif-only` | `False` | Shorthand alias for `--mode notif`. |
| `--only <list>` / `--features <list>` | — | Enable **only** the comma-separated features listed (overrides `--mode`).<br>Example: `--only pif,spoof-ui,teesim,boot-props` or `--only teesim,boot-props`. |
| `--skip <list>` / `--disable <list>` | — | Exclude specific comma-separated features from the chosen `--mode`.<br>Example: `--mode spoof --skip flag-secure`. |
| `--no-pif` | `False` | Disable `pif`. |
| `--no-flag-secure` | `False` | Disable `flag-secure` *(useful if you do not want to modify `services.jar` / `miui-services.jar`)*. |
| `--no-spoof-ui` | `False` | Disable `Settings.apk` spoofing UI injection. |
| `--no-teesim` | `False` | Disable `TEESimulator-RS` integration. |
| `--no-boot-props` | `False` | Disable Bootloader / Verified Boot Props integration. |
| `--no-notif-core` | `False` | Disable CN notification patches in `miui-services.jar`. |
| `--no-powerkeeper` | `False` | Disable `PowerKeeper.apk` patching. |
| `--no-notif-ui` | `False` | Disable `Settings.apk` CN notification UI injection. |

### B. Input, Output, SELinux & ROM Kitchen Paths

| Flag | Default | Description & Usage |
| :--- | :--- | :--- |
| `--input-dir <dir>` | `./rom_targets` | Directory containing stock ROM inputs (`framework.jar`, `Settings.apk`, `services.jar`, `miui-services.jar`, `PowerKeeper.apk`). |
| `--output-dir <dir>` | `./out` | Destination directory for build outputs. *(Automatically disables kitchen deployment unless `--deploy` is also passed.)* |
| `--system-ext-dir <dir>` | *(auto-detect)* | Stock `/system_ext` root path (e.g., extracted ROM image or `/system_ext` when running as root) so `patcher.py` merges `system_ext_sepolicy.cil`, `system_ext_file_contexts`, and `init.secureboot.rc` directly. If unreadable (non-root Termux), standalone `.fragment` files are written and merged automatically when `apply_system_ext.sh` runs. |
| `--skip-secilc` | `False` | Skip `/system/bin/secilc` SELinux policy validation. *(Leave default on Android; use only when cross-building on a non-Android host.)* |
| `--kitchen-dir <dir>` | `../hos_4dash`, `../hos4_dash` | Target ROM kitchen directory for deployment (repeatable). Copies patched artifacts, cleans stale oat/vdex, and registers `fs_config` / `file_contexts` entries. |
| `--no-deploy` | `False` | **Recommended in Termux**: skip automatic deployment to ROM kitchen directories. |
| `--deploy` | `False` | Force deployment to `--kitchen-dir` even when using a custom `--output-dir`. |

### C. Flashable Module Exporter (KernelSU / APatch / Magisk)

| Flag | Default | Description & Usage |
| :--- | :--- | :--- |
| `--export-module` | `False` | Package built artifacts from `out/` into a flashable **KernelSU / APatch / Magisk** module ZIP (`FrameworkForge_<mode>_module.zip`) complete with `kam.toml`, `sepolicy.rule`, `customize.sh`, `post-fs-data.sh`, `service.sh` (native `waitpid()` supervisor), `action.sh`, and `uninstall.sh`. |
| `--pack-only` | `False` | **Time-saver:** skips rebuilding `framework.jar`/`Settings.apk` and immediately repacks existing outputs in `out/` into a new module ZIP (implies `--export-module`). Ideal for updating module metadata or version tags in seconds. |
| `--module-zip <path.zip>` | `out/FrameworkForge_<mode>_module.zip` | Custom output path for the flashable ZIP (implies `--export-module`). Example: `--module-zip /sdcard/Download/my_spoof.zip`. |
| `--module-id <id>` | `frameworkforge_patcher` | Override `id=` in `module.prop` and `kam.toml`. |
| `--module-name <name>` | `FrameworkForge HyperOS Patcher` | Override `name=` displayed in your root manager. |
| `--module-version <ver>` | `v1.2.5` | Override `version=` in `module.prop`. |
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

- **Minimal Spoofing + UI + TEESimulator-RS + BootProps (without `flag-secure`)**:
  ```bash
  su -c 'cat /system/framework/framework.jar' > rom_targets/framework.jar
  su -c 'cat /system_ext/priv-app/Settings/Settings.apk' > rom_targets/Settings.apk
  ```
- **Additional files if enabling `flag-secure`**:
  ```bash
  su -c 'cat /system/framework/services.jar' > rom_targets/services.jar
  su -c 'cat /system_ext/framework/miui-services.jar' > rom_targets/miui-services.jar
  ```
- **Additional files if enabling `notif-core` & `powerkeeper`**:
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

### Recipe 1 — Most Popular: Spoofing Only (`pif + spoof-ui + teesim + boot-props`)
Requires only `framework.jar` and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode spoof --no-flag-secure --no-deploy --export-module
```
- **Output ZIP**: `out/FrameworkForge_spoof_module.zip`
- **Estimated time**: ~3–5 minutes on mobile.

### Recipe 2 — Full Spoofing + `FLAG_SECURE` Bypass Module ZIP (`pif + flag-secure + spoof-ui + teesim + boot-props`)
Requires `framework.jar`, `services.jar`, `miui-services.jar`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode spoof --no-deploy --export-module
```
- **Output ZIP**: `out/FrameworkForge_spoof_module.zip`

### Recipe 3 — TEESimulator-RS + BootProps Only Module ZIP (Untouched `framework.jar` / `Settings.apk`)
Requires **no files** in `rom_targets/` — completes in ~2 seconds:
```bash
python3 patcher.py --only teesim,boot-props --no-deploy --export-module --module-zip out/TEESim_BootProps_module.zip
```

### Recipe 4 — CN Notification Fix Only Module ZIP (`notif-core + powerkeeper + notif-ui`)
Requires `miui-services.jar`, `PowerKeeper.apk`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode notif --no-deploy --export-module
```
- **Output ZIP**: `out/FrameworkForge_notif_module.zip`

### Recipe 5 — All 8 Features Combined (`--mode both`)
Requires `framework.jar`, `services.jar`, `miui-services.jar`, `PowerKeeper.apk`, and `Settings.apk` in `rom_targets/`:
```bash
python3 patcher.py --mode both --no-deploy --export-module
```
- **Output ZIP**: `out/FrameworkForge_both_module.zip`

### Recipe 6 — Direct `/system_ext` Integration (No Root Module for `teesim` + `boot-props`)
Generates `out_teesim/system_ext/`, `apply_system_ext.sh`, and `rollback_system_ext.sh`:
```bash
python3 patcher.py --only teesim,boot-props --no-deploy --output-dir /sdcard/out_teesim
```
Then apply to `/system_ext` (recommended from TWRP/OrangeFox recovery with `/system_ext` mounted, or from a root shell):
```bash
sh /sdcard/out_teesim/apply_system_ext.sh /system_ext
```

### Recipe 7 — Instant Module ZIP Repack (`--pack-only`)
If `out/` already holds your built artifacts and you only want to change metadata/version or rename the ZIP without waiting for a full rebuild:
```bash
python3 patcher.py --mode spoof --no-flag-secure --pack-only --module-version v1.2.5 --module-zip /sdcard/Download/FrameworkForge_v1.2.5.zip
```

### Recipe 8 — Automated Deployment to a ROM Kitchen
```bash
python3 patcher.py --mode both --kitchen-dir /path/to/rom_kitchen
```

---

## 7. Build Verification & Installation

### 7.1 Verify Outputs Before Flashing *(Recommended)*
```bash
cd ~/FrameworkForgePatcher
ls -lh out/
zipalign -c -p 4 out/Settings.apk && echo "Settings.apk zipalign OK"
unzip -tq out/framework.jar && echo "framework.jar OK"
unzip -tq out/FrameworkForge_spoof_module.zip && echo "Module ZIP OK"
```
Confirm every command prints **OK** with zero errors.

### 7.2 Flash the Module ZIP in KernelSU / APatch / Magisk
1. Copy the module ZIP to `/sdcard/Download/`:
   ```bash
   cp out/FrameworkForge_spoof_module.zip /sdcard/Download/
   ```
2. Open **KernelSU / APatch / Magisk** → **Modules** → **Install from storage** → select `FrameworkForge_spoof_module.zip`.
   - *(If an older `tricky_store` or `AlwaysStrong` module is installed, `customize.sh` automatically disables it to avoid conflicting with the bundled `TEESimulator-RS` and migrates any existing keybox to `/data/system/keybox.xml`.)*
3. **Reboot** the device.

### 7.3 Post-Reboot Configuration
Open **Settings → Additional settings → Spoofing & integrity**:
1. Enable **Enable spoofing** (Master switch).
2. Enable **Google Play Services (GMS)**, **Google Play Store**, and **Google Photos** as needed.
3. Under **Device profile**:
   - Tap **Fetch official Pixel profile** to pick the latest **Android Canary** or **Android Beta** fingerprint across 23 Pixel models (Pixel 6a through Pixel 11), **or** tap **Active profile** to import a custom `.json`/`.prop` file. `teesim_sync` automatically updates `/data/system/teesim/security_patch.txt`.
   - Leave **Spoof initial SDK (`<= 32`)** enabled (default) for PIFork-compatible certification on Pixel 6a, Pixel 7+, and newer models.
4. Under **Hardware keystore**:
   - Tap **Attestation keybox** to import your valid `keybox.xml` — `teesim_sync` forwards it to `TEESimulator-RS` immediately **without requiring a reboot**.
   - Toggle **Auto-target all user apps (TEE)** depending on whether you want all installed user apps + core Google packages attested, or only core + explicitly configured apps.
5. Clear **Google Play Store** app data once when switching device models so Play Store refreshes its certification status.

### 7.4 Optional Runtime Health Check After Reboot
```bash
su -c '
echo "=== TEESimulator, supervisor & teesim_sync processes ==="
ps -AZ | grep -E "TEESimulator|supervisor|teesim_sync|keystore2" | grep -v grep
echo "=== keystore2 injection ==="
grep libTEESimulator /proc/$(pidof keystore2)/maps
echo "=== Keybox & CertGen logs ==="
ls -la /data/system/keybox.xml /data/system/teesim/
tail -n 5 /data/system/teesim/logs/certgen.log 2>/dev/null
echo "=== Bootloader / Verified Boot Props ==="
for p in ro.boot.verifiedbootstate ro.boot.vbmeta.device_state ro.boot.flash.locked ro.secureboot.lockstate ro.boot.veritymode; do
  echo "$p = $(getprop "$p")"
done
'
```
Healthy indicators:
- `TEESimulator`, `supervisor`, and `teesim_sync` are running (with ~0% idle CPU).
- `/proc/<keystore2>/maps` includes `libTEESimulator.so`.
- `/data/system/keybox.xml` has mode `-rw-r-----` (`1000:1000`) and `/data/system/teesim/keybox.xml` is synced (`0600 root:root`).
- `certgen.log` shows `assembled native cert result ... certs=5`.
- Bootloader properties report `green` / `locked` / `1` / `enforcing`.

---

## 8. Troubleshooting

| Symptom / Error | Root Cause | Proper Fix |
| :--- | :--- | :--- |
| `W: error: resource 'drawable/$$...' has invalid entry name '$$...'` | `$PREFIX/bin/aapt2` is still stock Termux `aapt2` (or was overwritten by `pkg upgrade`). | Re-run **Step 2.3** to install the patched ARM64 `aapt2`. |
| `java.lang.OutOfMemoryError: Java heap space` while rebuilding `Settings.apk` | `apktool` heap limit is still `1024M`. | Run `sed -i 's/-Xmx1024M/-Xmx2048M/' "$PREFIX/bin/apktool"` (**Step 2.4**) and ensure ≥ 2 GB free RAM. |
| `PermissionError` reading `rom_targets/` or writing `out/` | Files were copied via root explorer or `/sdcard` with non-Termux ownership. | Run `su -c "chown -R $(id -u):$(id -g) rom_targets out && chmod 644 rom_targets/*"`. |
| `zipalign: command not found` | The `aapt` package is not installed in Termux. | Run `pkg install -y aapt`. |
| `Settings.apk` crashes or fails to load after flashing the module | `Settings.apk` is rebuilt with `--copy-original` (preserving original `META-INF` without re-signing), which requires system APK signature verification to be disabled in the ROM. | Ensure your ROM disables APK signature verification (e.g., `services.jar` patch or CorePatch) and wipe `/data/system/package_cache/*`. |
| `[!] Stock system_ext SELinux files not found; writing standalone CIL/file_contexts fragments.` | **Not an error.** Non-root Termux cannot read `/system_ext/etc/selinux/` without `--system-ext-dir`. | Safe to ignore for **module ZIPs (`--export-module`)**, which use `sepolicy.rule`. For **direct `/system_ext` installs**, `apply_system_ext.sh` automatically merges the `.fragment` files when executed as root/in recovery. |
| Play Store stays Uncertified after flashing in KernelSU | System-mount metamodule (`meta-overlayfs` / `Hybrid Mount`) is inactive, keybox is unimported/revoked, or Play Store cached an old verdict. | Confirm your KernelSU metamodule is active, import an unrevoked `keybox.xml` in Settings, keep **Spoof initial SDK (`<= 32`)** ON, clear **Google Play Store** data, and reboot. |
| Roll back direct `/system_ext` installation | — | Run `sh /path/to/rollback_system_ext.sh /system_ext` from recovery or a root shell, then reboot. |
| Restore original Termux `aapt2` | — | Run `cp "$PREFIX/bin/aapt2.orig" "$PREFIX/bin/aapt2"`. |

---

## Credits & License

Licensed under the [FrameworkForgePatcher License](../LICENSE) (Copyright © 2026 **Jefino9488** — `https://github.com/Jefino9488/FrameworkForgePatcher`): any use, fork, or ROM/module redistribution is non-commercial and must retain attribution to **Jefino9488**.
