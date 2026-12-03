# FrameworkForge Native (`--native`) — Panduan Tanam Manual ke ROM (EROFS / Repack `.img`)

Panduan ini khusus untuk ROM yang partisinya **Read-Only** (**EROFS**, F2FS RO, atau EXT4 shared-blocks) sehingga tidak bisa di-flash langsung di TWRP dan harus **unpack → copy-paste file → edit config kitchen → repack `.img`**.

> **Catatan:** Jika partisi ROM Anda **EXT4 Read-Write**, cukup flash ZIP ini langsung lewat TWRP/OrangeFox — semua langkah di bawah sudah dijalankan otomatis oleh installer.

---

## Persiapan
1. **Ekstrak ZIP** ini ke satu folder kerja. Semua file yang akan ditanam berada di dalam folder `payload/`.
2. **Unpack partisi ROM** Anda menggunakan kitchen favorit (TIK, MIO-Kitchen, SuperR, dll.):
   - `system.img` *(atau `system_a.img` / `system_b.img` pada perangkat Dynamic A/B)*
   - `system_ext.img` *(atau `system_ext_a.img` / `system_ext_b.img`)*
3. Pastikan file konfigurasi hasil unpack (`*_fs_config` dan `*_file_contexts`) sudah tersedia di folder `config/` kitchen Anda.

> **Penting soal folder `system` (SAR vs Non-SAR):**
> Mayoritas ROM Android 10 ke atas menggunakan layout **SAR (System-as-Root)**, di mana folder `framework/` dan `lib64/` berada di dalam **`<folder_system>/system/`** (bukan langsung di root hasil unpack). Sesuaikan dengan isi folder hasil unpack ROM Anda.

---

## Langkah 1 — Tanam File ke Partisi `system`

1. **Copy & Timpa file inti:**
   - Copy `payload/framework.jar` → tempel & timpa ke `<system>/framework/framework.jar` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/services.jar` → tempel & timpa ke `<system>/framework/services.jar` — **permission `0644`** (`rw-r--r--`)
2. **Copy file baru:**
   - Copy `payload/libnativespoof.so` → tempel ke `<system>/lib64/libnativespoof.so` — **permission `0644`** (`rw-r--r--`)
3. **Hapus cache OAT lama (WAJIB agar tidak bootloop / patch terabaikan):**
   - Buka folder `<system>/framework/oat/arm64/`
   - Hapus semua file yang berawalan `services.`:
     - `services.odex` *(dan `services.odex.fsv_meta` jika ada)*
     - `services.vdex` *(dan `services.vdex.fsv_meta` jika ada)*
     - `services.art` *(dan `services.art.fsv_meta` jika ada)*

---

## Langkah 2 — Tanam File ke Partisi `system_ext`

### A. File Core ROM (sesuai yang tersedia di `payload/`)
1. **miui-services.jar:**
   - Copy `payload/miui-services.jar` → tempel & timpa ke `<system_ext>/framework/miui-services.jar` — **permission `0644`** (`rw-r--r--`)
   - Buka `<system_ext>/framework/oat/arm64/` → **hapus** `miui-services.odex`, `miui-services.vdex`, `miui-services.art` *(beserta `.fsv_meta` jika ada)*.
2. **Settings.apk:**
   - Copy `payload/Settings.apk` → tempel & timpa ke `<system_ext>/priv-app/Settings/Settings.apk` — **permission `0644`** (`rw-r--r--`)
   - Buka `<system_ext>/priv-app/Settings/oat/arm64/` → **hapus** `Settings.odex` dan `Settings.vdex`.
3. **PowerKeeper.apk** *(hanya jika ada di `payload/`)*:
   - Copy `payload/PowerKeeper.apk` → tempel & timpa ke `<system_ext>/app/PowerKeeper/PowerKeeper.apk` — **permission `0644`** (`rw-r--r--`)
   - Buka `<system_ext>/app/PowerKeeper/oat/arm64/` → **hapus** `PowerKeeper.odex` dan `PowerKeeper.vdex`.

### B. File Stack Native (`boot-props` & `teesim`)
Semua sumber berada di dalam folder `payload/system_ext/`:

1. **Folder `bin/`:**
   - Copy `payload/system_ext/bin/bootprops_spoof.sh` → tempel ke `<system_ext>/bin/bootprops_spoof.sh` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
   - Copy `payload/system_ext/bin/resetprop` → tempel ke `<system_ext>/bin/resetprop` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
2. **Folder `etc/init/`:**
   - Copy `payload/system_ext/etc/init/init.bootprops.rc` → tempel ke `<system_ext>/etc/init/init.bootprops.rc` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/system_ext/etc/init/init.secureboot.rc` → tempel & timpa ke `<system_ext>/etc/init/init.secureboot.rc` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/system_ext/etc/init/init.teesim.rc` → tempel ke `<system_ext>/etc/init/init.teesim.rc` — **permission `0644`** (`rw-r--r--`)
3. **Folder `lib64/`:**
   - Copy `payload/system_ext/lib64/libcertgen.so` → tempel ke `<system_ext>/lib64/libcertgen.so` — **permission `0644`** (`rw-r--r--`)
   - Copy `payload/system_ext/lib64/libTEESimulator.so` → tempel ke `<system_ext>/lib64/libTEESimulator.so` — **permission `0644`** (`rw-r--r--`)
4. **Folder `etc/teesim/`:**
   - Buat folder baru `<system_ext>/etc/teesim/` — **permission `0755`** (`rwxr-xr-x`)
   - Copy seluruh isi `payload/system_ext/etc/teesim/` ke `<system_ext>/etc/teesim/` dengan permission berikut:
     - `supervisor` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `teesim_sync` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `daemon` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `inject` — **permission `0755`** (`rwxr-xr-x`, owner `0:2000`)
     - `tee_classes.dex` — **permission `0644`** (`rw-r--r--`)
     - `keybox_fetch.dex` — **permission `0644`** (`rw-r--r--`)
     - `default_target.txt` — **permission `0644`** (`rw-r--r--`)
     - `default_security_patch.txt` — **permission `0644`** (`rw-r--r--`)
5. **Buat Symlink `libTEESimulator.so` di dalam `<system_ext>/etc/teesim/` (WAJIB):**
   - Pastikan file asli **hanya** ada di `<system_ext>/lib64/libTEESimulator.so` (**permission `0644`**).
   - Di dalam `<system_ext>/etc/teesim/`, buat **Symbolic Link (Symlink)** bernama `libTEESimulator.so` dengan target:
     ```text
     /system_ext/lib64/libTEESimulator.so
     ```
   - *(Di MT Manager: tekan tombol `+` → pilih **Symlink** → Nama: `libTEESimulator.so`, Path target: `/system_ext/lib64/libTEESimulator.so`. Permission symlink mengikuti target / `0644` di `fs_config`. Pada kitchen Windows/PC, pastikan baris symlink-nya juga ikut dimasukkan di `fs_config` pada Langkah 4.)*
   - **Alasan:** Android Bionic linker menolak `keystore2` memuat `.so` dari `/system_ext/etc/teesim/`, tetapi mengizinkan dari `/system_ext/lib64/`. Symlink ini membuat injector otomatis mengarah ke `/system_ext/lib64/libTEESimulator.so`.

> **Catatan:** Jangan meng-copy file `*.fragment` dari `payload/system_ext/etc/selinux/` langsung ke `<system_ext>/etc/selinux/`. File fragmen tersebut hanya dibuka untuk di-copy isinya pada Langkah 3.
> **Catatan Permission di Kitchen Windows/Android:** Di kitchen berbasis `fs_config` (Langkah 4), permission akhir saat repack `.img` tetap ditentukan oleh `*_fs_config`, namun menyamakan `0644`/`0755` sejak saat copy mencegah error bila kitchen memakai mode auto-scan filesystem.

---

## Langkah 3 — Edit SELinux di Dalam ROM (`<system_ext>/etc/selinux/`)

Langkah ini **WAJIB** agar Android `init` mengenali domain `teesim` dan `bootprops_spoof` saat booting. Gunakan text editor biasa (Notepad++ / VS Code / MT Manager Text Editor — pastikan format baris tetap **LF / Unix** dan ketiga file di bawah tetap ber-permission **`0644`** setelah disimpan).

1. **Edit `<system_ext>/etc/selinux/system_ext_file_contexts`:**
   - Buka file tersebut lalu scroll ke baris paling bawah, tambahkan 1 baris kosong.
   - Buka `payload/system_ext/etc/selinux/teesim_file_contexts.fragment` → copy semua isinya → paste ke baris paling bawah.
   - Buka `payload/system_ext/etc/selinux/bootprops_file_contexts.fragment` → copy semua isinya → paste di bawahnya.
   - Simpan file.

2. **Edit `<system_ext>/etc/selinux/system_ext_sepolicy.cil`:**
   - Buka file tersebut lalu scroll ke baris paling bawah, tambahkan 1 baris kosong.
   - Buka `payload/system_ext/etc/selinux/teesim_sepolicy.cil.fragment` → copy semua isinya → paste ke baris paling bawah.
   - Buka `payload/system_ext/etc/selinux/bootprops_sepolicy.cil.fragment` → copy semua isinya → paste di bawahnya.
   - Simpan file.

3. **Ubah `<system_ext>/etc/selinux/system_ext_sepolicy_and_mapping.sha256` (KRUSIAL!):**
   - Buka file `<system_ext>/etc/selinux/system_ext_sepolicy_and_mapping.sha256` dengan text editor.
   - Di dalamnya hanya ada 1 baris kode 64 karakter hex (hash lama).
   - **Ubah 1–2 karakter terakhir** (misalnya ubah huruf/angka terakhir `a` → `b`, atau ganti nilainya agar berbeda dari hash bawaan ROM), lalu simpan.
   - **Kenapa ini wajib?** Saat boot, Android `init` mencocokkan isi file `.sha256` ini dengan salinan di `/vendor` atau `/odm/etc/selinux/precompiled_sepolicy.system_ext_sepolicy_and_mapping.sha256`. Jika masih sama persis, `init` akan memakai `precompiled_sepolicy` lama dan **mengabaikan** semua aturan baru yang baru Anda tambahkan di `system_ext_sepolicy.cil`. Dengan mengubah isinya agar tidak cocok lagi, `init` dipaksa meng-compile policy baru secara otomatis saat boot.

---

## Langkah 4 — Tambahkan Entri ke `fs_config` Kitchen (Permission & Owner)

Buka folder `config/` hasil unpack kitchen Anda. Lihat 5 baris paling atas pada file `*_fs_config` untuk mengetahui pola penamaan prefix kitchen Anda:
- Jika diawali `system_ext/...` (tanpa `_a`/`_b`) → pakai **Opsi 1 (Non-A/B / Tanpa Suffix)**.
- Jika diawali `system_ext_a/...` atau `system_ext_b/...` → pakai **Opsi 2 (Dynamic A/B `_a` / `_b`)**.

> **Info:** File yang hanya **ditimpa** (`framework.jar`, `services.jar`, `miui-services.jar`, `Settings.apk`, `PowerKeeper.apk`, dan `init.secureboot.rc` bila sebelumnya sudah ada) sudah terdaftar di `fs_config` asli ROM — **tidak perlu ditulis ulang**. Cukup tambahkan **file-file baru** di bawah ke baris paling bawah `*_fs_config`.

### A. Tambahkan ke `system_fs_config` *(atau `system_a_fs_config` / `system_b_fs_config`)*

Pilih **satu baris saja** yang sesuai dengan struktur header `*_fs_config` Anda:

```text
# Opsi 1a — Tanpa suffix slot, layout SAR (mayoritas ROM Android 10+):
system/system/lib64/libnativespoof.so 0 0 0644

# Opsi 1b — Tanpa suffix slot, layout Non-SAR:
system/lib64/libnativespoof.so 0 0 0644

# Opsi 2a — Dynamic A/B Slot A (SAR):
system_a/system/lib64/libnativespoof.so 0 0 0644

# Opsi 2b — Dynamic A/B Slot B (SAR):
system_b/system/lib64/libnativespoof.so 0 0 0644
```

### B. Tambahkan ke `system_ext_fs_config` *(atau `system_ext_a_fs_config` / `system_ext_b_fs_config`)*

**Opsi 1 — Tanpa suffix slot (`system_ext.img`):**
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

**Opsi 2 — Dynamic A/B dengan suffix `_a` *(untuk slot B, cukup ganti semua `system_ext_a/` di awal baris menjadi `system_ext_b/`)*:**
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

> **Perhatian pada baris symlink:** Target di ujung kanan **tetap** `/system_ext/lib64/libTEESimulator.so` (jangan diubah jadi `/system_ext_a/...`), karena saat HP menyala partisi tetap di-mount di `/system_ext`.
> Jika `init.secureboot.rc` sudah ada di `system_ext_fs_config` bawaan ROM, hapus baris duplikatnya agar tidak bentrok.

---

## Langkah 5 — Tambahkan Entri ke `file_contexts` Kitchen (Label `_exec` Image)

Ini adalah file `config/*_file_contexts` milik **kitchen** (berbeda dari file di Langkah 3). File ini menentukan label SELinux (termasuk izin **`_exec`** pada binary/script) yang ditanam ke dalam image `.img` saat repack.

### A. Tambahkan ke baris paling bawah `config/system_file_contexts` *(atau `system_a` / `system_b`)*

**Opsi Universal (langsung jalan untuk Non-A/B, `_a`, `_b`, SAR & Non-SAR):**
```text
/(system|system_a|system_b)(/system)?/lib64/libnativespoof\.so   u:object_r:system_lib_file:s0
```
*(Jika kitchen Anda tidak mendukung regex `(a|b)`, pakai salah satu baris literal berikut sesuai prefix di file `*_file_contexts` Anda:)*
```text
# Tanpa suffix slot (SAR):
/system/system/lib64/libnativespoof\.so   u:object_r:system_lib_file:s0

# Tanpa suffix slot (Non-SAR):
/system/lib64/libnativespoof\.so          u:object_r:system_lib_file:s0

# Dynamic A/B Slot A (SAR):
/system_a/system/lib64/libnativespoof\.so u:object_r:system_lib_file:s0

# Dynamic A/B Slot B (SAR):
/system_b/system/lib64/libnativespoof\.so u:object_r:system_lib_file:s0
```

### B. Tambahkan ke baris paling bawah `config/system_ext_file_contexts` *(atau `system_ext_a` / `system_ext_b`)*

**Opsi 1 — Regex Universal (berlaku sekaligus untuk `system_ext`, `system_ext_a`, dan `system_ext_b`):**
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

**Opsi 2 — Path Literal *(jika kitchen menolak regex; ganti `/system_ext/` menjadi `/system_ext_a/` atau `/system_ext_b/` jika pakai slot)*:**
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

> **3 Label `_exec` Paling Krusial:**
> 1. `bin/bootprops_spoof.sh` → **`u:object_r:bootprops_spoof_exec:s0`**
> 2. `etc/teesim/supervisor` → **`u:object_r:teesim_exec:s0`**
> 3. `etc/teesim/teesim_sync` → **`u:object_r:teesim_exec:s0`**
>
> *(Catatan: `bin/resetprop`, `etc/teesim/daemon`, dan `etc/teesim/inject` memang sengaja `u:object_r:system_file:s0` karena dipanggil dari dalam domain `bootprops_spoof`/`teesim`, bukan langsung oleh `init`.)*
> Pastikan urutan `supervisor` dan `teesim_sync` selalu berada **di bawah** baris wildcard `etc/teesim(/.*)?`.

---

## Langkah 6 — Ringkasan Permission & Repack `.img`

### Ringkasan Cepat Permission Semua File Baru
- **Folder (`etc/teesim`)**: Owner `0:0` (`root:root`), Mode `0755` (`rwxr-xr-x`)
- **Executable (`bootprops_spoof.sh`, `resetprop`, `supervisor`, `teesim_sync`, `daemon`, `inject`)**: Owner `0:2000` (`root:shell`), Mode `0755` (`rwxr-xr-x`)
- **Library (`libnativespoof.so`, `libcertgen.so`, `libTEESimulator.so`)**: Owner `0:0` (`root:root`), Mode `0644` (`rw-r--r--`), Context `u:object_r:system_lib_file:s0`
- **File data / config / init `.rc` / `.dex` / `.txt` / `.jar` / `.apk`**: Owner `0:0` (`root:root`), Mode `0644` (`rw-r--r--`), Context `u:object_r:system_file:s0`
- **Symlink (`etc/teesim/libTEESimulator.so`)**: mengarah ke `/system_ext/lib64/libTEESimulator.so`

### Repack & Flash
1. Repack folder `system` dan `system_ext` ke format target (EROFS / EXT4) lewat menu **Repack** di kitchen Anda (pastikan menggunakan `*_fs_config` dan `*_file_contexts` yang baru diedit).
2. Jika ROM memakai `super.img`, bungkus ulang semua partisi ke `super.img` baru melalui menu **Repack Super** di kitchen, atau flash langsung `system` & `system_ext` hasil repack lewat `fastbootd` ke slot aktif Anda.
3. Jika menimpa instalasi ROM lama (dirty flash), lakukan **Wipe Dalvik / ART Cache** di TWRP sebelum reboot.

---

## Langkah 7 — Cek Hasil Setelah Boot
1. **Menu Settings:** jika `Settings.apk` ikut ditanam, menu pengaturan Spoof/Keybox akan muncul di Settings ROM.
2. **Aplikasi Key Attestation:** buka aplikasi *Key Attestation* — status **Bootloader** harus terbaca **Locked** dan **Verified Boot = Green** (menandakan `bootprops_spoof` & `TEESimulator` keduanya aktif).
3. **Cek cepat via File Manager Root (opsional, mis. MT Manager → Properties):**
   - `/system_ext/bin/bootprops_spoof.sh` → Context `bootprops_spoof_exec`
   - `/system_ext/etc/teesim/supervisor` & `teesim_sync` → Context `teesim_exec`
   - `/system_ext/etc/teesim/libTEESimulator.so` → terlihat sebagai **Symlink** ke `/system_ext/lib64/libTEESimulator.so`
