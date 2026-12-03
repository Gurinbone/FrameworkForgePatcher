# FrameworkForge Native (`--native`) — Manual ROM Integration Guide (EROFS / `.img` Repack)

This guide is specifically for ROMs with **Read-Only** partitions (**EROFS**, F2FS RO, or EXT4 shared-blocks) that cannot be flashed directly in TWRP and therefore require **unpack → copy-paste files → edit kitchen configs → repack `.img`**.

> **Note:** If your ROM partitions are **EXT4 Read-Write**, simply flash this ZIP directly in TWRP/OrangeFox — all steps below are handled automatically by the installer.

---

## Preparation
1. **Extract this ZIP** into a working directory. All files to be integrated are inside the `payload/` folder.
2. **Unpack your ROM partitions** using your preferred ROM kitchen (TIK, MIO-Kitchen, SuperR, etc.):
   - `system.img` *(or `system_a.img` / `system_b.img` on Dynamic A/B devices)*
   - `system_ext.img` *(or `system_ext_a.img` / `system_ext_b.img`)*
3. Make sure the extracted configuration files (`*_fs_config` and `*_file_contexts`) are present in your kitchen's `config/` folder.

> **Important note on the `system` folder (SAR vs Non-SAR):**
> Most Android 10+ ROMs use a **SAR (System-as-Root)** layout, where `framework/` and `lib64/` live inside **`<system_dir>/system/`** (rather than directly at the unpacked root). Adjust paths according to your unpacked ROM directory structure.

---

## Step 1 — Install Files to the `system` Partition

1. **Copy & Replace core files:**
   - Copy `payload/framework.jar` → paste & overwrite `<system>/framework/framework.jar` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/services.jar` → paste & overwrite `<system>/framework/services.jar` — **permission `0644`** (`rw-r--r--`)
2. **Copy new file:**
   - Copy `payload/libnativespoof.so` → paste into `<system>/lib64/libnativespoof.so` — **permission `0644`** (`rw-r--r--`)
3. **Delete stale OAT cache (REQUIRED to prevent bootloops or ignored patches):**
   - Open `<system>/framework/oat/arm64/`
   - Delete all files starting with `services.`:
     - `services.odex` *(and `services.odex.fsv_meta` if present)*
     - `services.vdex` *(and `services.vdex.fsv_meta` if present)*
     - `services.art` *(and `services.art.fsv_meta` if present)*

---

## Step 2 — Install Files to the `system_ext` Partition

### A. Core ROM Files (whichever are included in `payload/`)
1. **miui-services.jar:**
   - Copy `payload/miui-services.jar` → paste & overwrite `<system_ext>/framework/miui-services.jar` — **permission `0644`** (`rw-r--r--`)
   - Open `<system_ext>/framework/oat/arm64/` → **delete** `miui-services.odex`, `miui-services.vdex`, `miui-services.art` *(plus any `.fsv_meta` files if present)*.
2. **Settings.apk:**
   - Copy `payload/Settings.apk` → paste & overwrite `<system_ext>/priv-app/Settings/Settings.apk` — **permission `0644`** (`rw-r--r--`)
   - Open `<system_ext>/priv-app/Settings/oat/arm64/` → **delete** `Settings.odex` and `Settings.vdex`.
3. **PowerKeeper.apk** *(only if present in `payload/`)*:
   - Copy `payload/PowerKeeper.apk` → paste & overwrite `<system_ext>/app/PowerKeeper/PowerKeeper.apk` — **permission `0644`** (`rw-r--r--`)
   - Open `<system_ext>/app/PowerKeeper/oat/arm64/` → **delete** `PowerKeeper.odex` and `PowerKeeper.vdex`.

### B. Native Stack Files (`boot-props` & `teesim`)
All source files are located inside `payload/system_ext/`:

1. **`bin/` folder:**
   - Copy `payload/system_ext/bin/bootprops_spoof.sh` → paste into `<system_ext>/bin/bootprops_spoof.sh` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
   - Copy `payload/system_ext/bin/resetprop` → paste into `<system_ext>/bin/resetprop` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
2. **`etc/init/` folder:**
   - Copy `payload/system_ext/etc/init/init.bootprops.rc` → paste into `<system_ext>/etc/init/init.bootprops.rc` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/system_ext/etc/init/init.secureboot.rc` → paste & overwrite `<system_ext>/etc/init/init.secureboot.rc` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/system_ext/etc/init/init.teesim.rc` → paste into `<system_ext>/etc/init/init.teesim.rc` — **permission `0644`** (`rw-r--r--`)
3. **`lib64/` folder:**
   - Copy `payload/system_ext/lib64/libcertgen.so` → paste into `<system_ext>/lib64/libcertgen.so` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/system_ext/lib64/libTEESimulator.so` → paste into `<system_ext>/lib64/libTEESimulator.so` — **permission `0644`** (`rw-r--r--`)
4. **`etc/teesim/` folder:**
   - Create a new folder `<system_ext>/etc/teesim/` — **permission `0755`** (`rwxr-xr-x`)
   - Copy all files from `payload/system_ext/etc/teesim/` into `<system_ext>/etc/teesim/` with these permissions:
     - `supervisor` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `teesim_sync` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `daemon` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `inject` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `tee_classes.dex` — **permission `0644`** (`rw-r--r--`)
     - `keybox_fetch.dex` — **permission `0644`** (`rw-r--r--`)
     - `default_target.txt` — **permission `0644`** (`rw-r--r--`)
     - `default_security_patch.txt` — **permission `0644`** (`rw-r--r--`)
5. **Create the `libTEESimulator.so` Symlink inside `<system_ext>/etc/teesim/` (REQUIRED):**
   - Make sure the actual `.so` file exists **only** at `<system_ext>/lib64/libTEESimulator.so` (**permission `0644`**).
   - Inside `<system_ext>/etc/teesim/`, create a **Symbolic Link (Symlink)** named `libTEESimulator.so` pointing to:
     ```text
     /system_ext/lib64/libTEESimulator.so
     ```
   - *(In MT Manager: tap `+` → choose **Symlink** → Name: `libTEESimulator.so`, Link path: `/system_ext/lib64/libTEESimulator.so`. Symlink permissions follow the target / `0644` in `fs_config`. On Windows/PC kitchens, make sure the symlink entry is also added to `fs_config` in Step 4.)*
   - **Why:** Android's Bionic linker blocks `keystore2` from loading `.so` libraries out of `/system_ext/etc/teesim/`, but permits `/system_ext/lib64/`. This symlink makes the injector (`realpath`) automatically resolve to `/system_ext/lib64/libTEESimulator.so`.

> **Note:** Do **not** copy the `*.fragment` files from `payload/system_ext/etc/selinux/` directly into `<system_ext>/etc/selinux/`. Those fragment files are only meant to be opened and have their contents pasted in Step 3.
> **Permission Note for Windows/Android Kitchens:** In `fs_config`-based kitchens (Step 4), final image permissions during `.img` repack are governed by `*_fs_config`, but setting matching `0644`/`0755` permissions when copying avoids errors if your kitchen uses filesystem auto-scan mode.

---

## Step 3 — Edit In-ROM SELinux Files (`<system_ext>/etc/selinux/`)

This step is **REQUIRED** so Android `init` recognizes the `teesim` and `bootprops_spoof` domains at boot. Use a plain text editor (Notepad++ / VS Code / MT Manager Text Editor — make sure line endings stay **LF / Unix** and all three files below remain **`0644`** after saving).

1. **Edit `<system_ext>/etc/selinux/system_ext_file_contexts`:**
   - Open the file, scroll to the very bottom, and add 1 blank line.
   - Open `payload/system_ext/etc/selinux/teesim_file_contexts.fragment` → copy all contents → paste at the bottom.
   - Open `payload/system_ext/etc/selinux/bootprops_file_contexts.fragment` → copy all contents → paste directly below it.
   - Save the file.

2. **Edit `<system_ext>/etc/selinux/system_ext_sepolicy.cil`:**
   - Open the file, scroll to the very bottom, and add 1 blank line.
   - Open `payload/system_ext/etc/selinux/teesim_sepolicy.cil.fragment` → copy all contents → paste at the bottom.
   - Open `payload/system_ext/etc/selinux/bootprops_sepolicy.cil.fragment` → copy all contents → paste directly below it.
   - Save the file.

3. **Modify `<system_ext>/etc/selinux/system_ext_sepolicy_and_mapping.sha256` (CRUCIAL!):**
   - Open `<system_ext>/etc/selinux/system_ext_sepolicy_and_mapping.sha256` in a text editor.
   - Inside is a single 64-character hex string (the stock hash).
   - **Change the last 1–2 characters** (for example, change the final character `a` → `b`, or alter its value so it differs from the stock ROM hash), then save.
   - **Why is this required?** At boot, Android `init` compares this `.sha256` file against the copy in `/vendor` or `/odm/etc/selinux/precompiled_sepolicy.system_ext_sepolicy_and_mapping.sha256`. If they still match, `init` loads the stale `precompiled_sepolicy` and **ignores** all new rules you added to `system_ext_sepolicy.cil`. Changing the hash forces `init` to automatically compile the updated CIL policy at boot.

---

## Step 4 — Add Entries to Kitchen `fs_config` (Permissions & Ownership)

Open the `config/` folder generated by your kitchen. Check the first 5 lines of your `*_fs_config` file to identify your kitchen's path prefix convention:
- If lines start with `system_ext/...` (no `_a`/`_b`) → use **Option 1 (Non-A/B / No Slot Suffix)**.
- If lines start with `system_ext_a/...` or `system_ext_b/...` → use **Option 2 (Dynamic A/B `_a` / `_b`)**.

> **Info:** Files that were only **overwritten** (`framework.jar`, `services.jar`, `miui-services.jar`, `Settings.apk`, `PowerKeeper.apk`, and `init.secureboot.rc` if it already existed) are already registered in the stock ROM's `fs_config` — **do not duplicate them**. Only append the **newly added files** below to the bottom of `*_fs_config`.

### A. Append to `system_fs_config` *(or `system_a_fs_config` / `system_b_fs_config`)*

Pick **only the one line** that matches your `*_fs_config` header structure:

```text
# Option 1a — No slot suffix, SAR layout (most Android 10+ ROMs):
system/system/lib64/libnativespoof.so 0 0 0644

# Option 1b — No slot suffix, Non-SAR layout:
system/lib64/libnativespoof.so 0 0 0644

# Option 2a — Dynamic A/B Slot A (SAR):
system_a/system/lib64/libnativespoof.so 0 0 0644

# Option 2b — Dynamic A/B Slot B (SAR):
system_b/system/lib64/libnativespoof.so 0 0 0644
```

### B. Append to `system_ext_fs_config` *(or `system_ext_a_fs_config` / `system_ext_b_fs_config`)*

**Option 1 — No slot suffix (`system_ext.img`):**
```text
system_ext/bin/bootprops_spoof.sh 0 2000 0755
system_ext/bin/resetprop 0 2000 0755
system_ext/etc/init/init.bootprops.rc 0 0 0644
system_ext/etc/init/init.secureboot.rc 0 0 0644
system_ext/etc/init/init.teesim.rc 0 0 0644
system_ext/lib64/libcertgen.so 0 0 0644
system_ext/lib64/libTEESimulator.so 0 0 0644
system_ext/etc/teesim 0 0 0755
system_ext/etc/teesim/supervisor 0 2000 0755
system_ext/etc/teesim/teesim_sync 0 2000 0755
system_ext/etc/teesim/daemon 0 2000 0755
system_ext/etc/teesim/inject 0 2000 0755
system_ext/etc/teesim/libTEESimulator.so 0 0 0644 /system_ext/lib64/libTEESimulator.so
system_ext/etc/teesim/tee_classes.dex 0 0 0644
system_ext/etc/teesim/keybox_fetch.dex 0 0 0644
system_ext/etc/teesim/default_target.txt 0 0 0644
system_ext/etc/teesim/default_security_patch.txt 0 0 0644
```

**Option 2 — Dynamic A/B with `_a` suffix *(for slot B, simply replace every leading `system_ext_a/` with `system_ext_b/`)*:**
```text
system_ext_a/bin/bootprops_spoof.sh 0 2000 0755
system_ext_a/bin/resetprop 0 2000 0755
system_ext_a/etc/init/init.bootprops.rc 0 0 0644
system_ext_a/etc/init/init.secureboot.rc 0 0 0644
system_ext_a/etc/init/init.teesim.rc 0 0 0644
system_ext_a/lib64/libcertgen.so 0 0 0644
system_ext_a/lib64/libTEESimulator.so 0 0 0644
system_ext_a/etc/teesim 0 0 0755
system_ext_a/etc/teesim/supervisor 0 2000 0755
system_ext_a/etc/teesim/teesim_sync 0 2000 0755
system_ext_a/etc/teesim/daemon 0 2000 0755
system_ext_a/etc/teesim/inject 0 2000 0755
system_ext_a/etc/teesim/libTEESimulator.so 0 0 0644 /system_ext/lib64/libTEESimulator.so
system_ext_a/etc/teesim/tee_classes.dex 0 0 0644
system_ext_a/etc/teesim/keybox_fetch.dex 0 0 0644
system_ext_a/etc/teesim/default_target.txt 0 0 0644
system_ext_a/etc/teesim/default_security_patch.txt 0 0 0644
```

> **Watch out on the symlink line:** The target on the far right **must stay** `/system_ext/lib64/libTEESimulator.so` (do **not** change it to `/system_ext_a/...`), because at runtime the partition is always mounted at `/system_ext`.
> If `init.secureboot.rc` already exists in your stock `system_ext_fs_config`, remove the duplicate entry to avoid conflicts.

---

## Step 5 — Add Entries to Kitchen `file_contexts` (Image `_exec` Labels)

This is the **kitchen's** `config/*_file_contexts` file (separate from the in-ROM file in Step 3). It sets the SELinux labels (including **`_exec`** labels for binaries/scripts) written into the `.img` filesystem during repack.

### A. Append to the bottom of `config/system_file_contexts` *(or `system_a` / `system_b`)*

**Universal Option (works for Non-A/B, `_a`, `_b`, SAR & Non-SAR):**
```text
/(system|system_a|system_b)(/system)?/lib64/libnativespoof\.so   u:object_r:system_lib_file:s0
```
*(If your kitchen does not support `(a|b)` regex groups, use the matching literal line below according to your `*_file_contexts` prefix:)*
```text
# No slot suffix (SAR):
/system/system/lib64/libnativespoof\.so   u:object_r:system_lib_file:s0

# No slot suffix (Non-SAR):
/system/lib64/libnativespoof\.so          u:object_r:system_lib_file:s0

# Dynamic A/B Slot A (SAR):
/system_a/system/lib64/libnativespoof\.so u:object_r:system_lib_file:s0

# Dynamic A/B Slot B (SAR):
/system_b/system/lib64/libnativespoof\.so u:object_r:system_lib_file:s0
```

### B. Append to the bottom of `config/system_ext_file_contexts` *(or `system_ext_a` / `system_ext_b`)*

**Option 1 — Universal Regex (covers `system_ext`, `system_ext_a`, and `system_ext_b` at once):**
```text
/(system_ext|system_ext_a|system_ext_b)/bin/bootprops_spoof\.sh                   u:object_r:bootprops_spoof_exec:s0
/(system_ext|system_ext_a|system_ext_b)/bin/resetprop                             u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/init/init\.bootprops\.rc              u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/init/init\.secureboot\.rc             u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/init/init\.teesim\.rc                 u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/lib64/libcertgen\.so                      u:object_r:system_lib_file:s0
/(system_ext|system_ext_a|system_ext_b)/lib64/libTEESimulator\.so                 u:object_r:system_lib_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim(/.*)?                          u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/supervisor                     u:object_r:teesim_exec:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/teesim_sync                    u:object_r:teesim_exec:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/daemon                         u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/inject                         u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/libTEESimulator\.so            u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/tee_classes\.dex               u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/keybox_fetch\.dex              u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/default_target\.txt            u:object_r:system_file:s0
/(system_ext|system_ext_a|system_ext_b)/etc/teesim/default_security_patch\.txt    u:object_r:system_file:s0
```

**Option 2 — Literal Paths *(if your kitchen rejects regex groups; replace `/system_ext/` with `/system_ext_a/` or `/system_ext_b/` if using a slot suffix)*:**
```text
/system_ext/bin/bootprops_spoof\.sh                   u:object_r:bootprops_spoof_exec:s0
/system_ext/bin/resetprop                             u:object_r:system_file:s0
/system_ext/etc/init/init\.bootprops\.rc              u:object_r:system_file:s0
/system_ext/etc/init/init\.secureboot\.rc             u:object_r:system_file:s0
/system_ext/etc/init/init\.teesim\.rc                 u:object_r:system_file:s0
/system_ext/lib64/libcertgen\.so                      u:object_r:system_lib_file:s0
/system_ext/lib64/libTEESimulator\.so                 u:object_r:system_lib_file:s0
/system_ext/etc/teesim                                u:object_r:system_file:s0
/system_ext/etc/teesim/supervisor                     u:object_r:teesim_exec:s0
/system_ext/etc/teesim/teesim_sync                    u:object_r:teesim_exec:s0
/system_ext/etc/teesim/daemon                         u:object_r:system_file:s0
/system_ext/etc/teesim/inject                         u:object_r:system_file:s0
/system_ext/etc/teesim/libTEESimulator\.so            u:object_r:system_file:s0
/system_ext/etc/teesim/tee_classes\.dex               u:object_r:system_file:s0
/system_ext/etc/teesim/keybox_fetch\.dex              u:object_r:system_file:s0
/system_ext/etc/teesim/default_target\.txt            u:object_r:system_file:s0
/system_ext/etc/teesim/default_security_patch\.txt    u:object_r:system_file:s0
```

> **The 3 Most Critical `_exec` Labels:**
> 1. `bin/bootprops_spoof.sh` → **`u:object_r:bootprops_spoof_exec:s0`**
> 2. `etc/teesim/supervisor` → **`u:object_r:teesim_exec:s0`**
> 3. `etc/teesim/teesim_sync` → **`u:object_r:teesim_exec:s0`**
>
> *(Note: `bin/resetprop`, `etc/teesim/daemon`, and `etc/teesim/inject` are intentionally labeled `u:object_r:system_file:s0` because they are invoked from inside the `bootprops_spoof`/`teesim` domains rather than directly by `init`.)*
> Make sure the `supervisor` and `teesim_sync` lines always appear **below** the `etc/teesim(/.*)?` wildcard line.

---

## Step 6 — Permission Summary & `.img` Repack

### Quick Permission Summary for All New Files
- **Folder (`etc/teesim`)**: Owner `0:0` (`root:root`), Mode `0755` (`rwxr-xr-x`)
- **Executables (`bootprops_spoof.sh`, `resetprop`, `supervisor`, `teesim_sync`, `daemon`, `inject`)**: Owner `0:2000` (`root:shell`), Mode `0755` (`rwxr-xr-x`)
- **Shared Libraries (`libnativespoof.so`, `libcertgen.so`, `libTEESimulator.so`)**: Owner `0:0` (`root:root`), Mode `0644` (`rw-r--r--`), Context `u:object_r:system_lib_file:s0`
- **Data / Config / Init `.rc` / `.dex` / `.txt` / `.jar` / `.apk` files**: Owner `0:0` (`root:root`), Mode `0644` (`rw-r--r--`), Context `u:object_r:system_file:s0`
- **Symlink (`etc/teesim/libTEESimulator.so`)**: points to `/system_ext/lib64/libTEESimulator.so`

### Repack & Flash
1. Repack the `system` and `system_ext` folders into your target format (EROFS / EXT4) using your kitchen's **Repack** menu (ensure it uses the edited `*_fs_config` and `*_file_contexts` files).
2. If your ROM uses `super.img`, repack all partitions into a new `super.img` via your kitchen's **Repack Super** menu, or flash the repacked `system` & `system_ext` images directly via `fastbootd` to your active slot.
3. If flashing over an existing ROM installation (dirty flash), **Wipe Dalvik / ART Cache** in TWRP before rebooting.

---

## Step 7 — Post-Boot Verification
1. **Settings Menu:** if `Settings.apk` was integrated, the Spoof/Keybox settings menu should appear in ROM Settings.
2. **Key Attestation App:** open *Key Attestation* — **Bootloader** status should report **Locked** and **Verified Boot = Green** (confirming both `bootprops_spoof` and `TEESimulator` are active).
3. **Quick check via a Root File Manager (optional, e.g., MT Manager → Properties):**
   - `/system_ext/bin/bootprops_spoof.sh` → Context `bootprops_spoof_exec`
   - `/system_ext/etc/teesim/supervisor` & `teesim_sync` → Context `teesim_exec`
   - `/system_ext/etc/teesim/libTEESimulator.so` → shown as a **Symlink** pointing to `/system_ext/lib64/libTEESimulator.so`
