package com.frameworkforge.patcher

import android.Manifest
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.OpenableColumns
import android.provider.Settings
import android.view.View
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import androidx.core.widget.doAfterTextChanged
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.frameworkforge.patcher.databinding.ActivityMainBinding
import com.frameworkforge.patcher.model.AttestationMode
import com.frameworkforge.patcher.model.InputFiles
import com.frameworkforge.patcher.model.PatchConfig
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.io.FileOutputStream

class MainActivity : AppCompatActivity() {

    private enum class InputSlot(val defaultName: String, val liveRomPath: String) {
        FRAMEWORK("framework.jar", "/system/framework/framework.jar"),
        SERVICES("services.jar", "/system/framework/services.jar"),
        MIUI_SERVICES("miui-services.jar", "/system_ext/framework/miui-services.jar"),
        POWER_KEEPER("PowerKeeper.apk", "/system_ext/app/PowerKeeper/PowerKeeper.apk"),
        SETTINGS("Settings.apk", "/system_ext/priv-app/Settings/Settings.apk")
    }

    private lateinit var binding: ActivityMainBinding
    private var activePickSlot: InputSlot? = null

    private val pickedFiles = mutableMapOf<InputSlot, File>()
    private val pickedLabels = mutableMapOf<InputSlot, String>()

    private val filePicker = registerForActivityResult(ActivityResultContracts.OpenDocument()) { uri: Uri? ->
        val slot = activePickSlot ?: return@registerForActivityResult
        if (uri == null) return@registerForActivityResult
        copyUriToCache(slot, uri)
    }

    private val notifPermLauncher = registerForActivityResult(ActivityResultContracts.RequestPermission()) {
        // Proceed regardless; notification is informational only
    }

    private val legacyStorageLauncher = registerForActivityResult(ActivityResultContracts.RequestMultiplePermissions()) {
        updateUiState()
    }

    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        WindowCompat.setDecorFitsSystemWindows(window, false)
        window.statusBarColor = Color.TRANSPARENT
        WindowInsetsControllerCompat(window, window.decorView).isAppearanceLightStatusBars = false

        binding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(binding.root)

        val baseToolbarTop = binding.toolbar.paddingTop
        val baseScrollBottom = binding.scrollView.paddingBottom
        ViewCompat.setOnApplyWindowInsetsListener(binding.root) { _, insets ->
            val topInset = insets.getInsets(
                WindowInsetsCompat.Type.statusBars() or WindowInsetsCompat.Type.displayCutout()
            ).top
            val bottomInset = insets.getInsets(
                WindowInsetsCompat.Type.navigationBars() or WindowInsetsCompat.Type.ime()
            ).bottom
            binding.toolbar.setPadding(
                binding.toolbar.paddingLeft,
                baseToolbarTop + topInset,
                binding.toolbar.paddingRight,
                binding.toolbar.paddingBottom
            )
            binding.scrollView.setPadding(
                binding.scrollView.paddingLeft,
                binding.scrollView.paddingTop,
                binding.scrollView.paddingRight,
                baseScrollBottom + bottomInset
            )
            insets
        }
        ViewCompat.requestApplyInsets(binding.root)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            notifPermLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
        }

        bindControls()
        observePatcherState()
        updateUiState()
    }

    override fun onResume() {
        super.onResume()
        updateUiState()
    }

    private fun bindControls() {
        val refresh = { updateUiState() }

        binding.rgAttestationMode.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbFlagSecure.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbNotifCore.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbPowerKeeper.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbSettingsSpoofMenu.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbSettingsPhotos.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbSettingsAppSpoof.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbSettingsFlagSecureSub.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbSettingsFlagSecureStandalone.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbSettingsNotifMenu.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbOutRaw.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbOutModule.setOnCheckedChangeListener { _, _ -> refresh() }
        binding.cbOutTwrp.setOnCheckedChangeListener { _, _ -> refresh() }

        binding.etOutputFolder.doAfterTextChanged { refresh() }

        binding.btnPickFramework.setOnClickListener { openPicker(InputSlot.FRAMEWORK) }
        binding.btnPickServices.setOnClickListener { openPicker(InputSlot.SERVICES) }
        binding.btnPickMiuiServices.setOnClickListener { openPicker(InputSlot.MIUI_SERVICES) }
        binding.btnPickPowerKeeper.setOnClickListener { openPicker(InputSlot.POWER_KEEPER) }
        binding.btnPickSettings.setOnClickListener { openPicker(InputSlot.SETTINGS) }

        binding.btnAutoRoot.setOnClickListener { autoPullFromRunningRom() }
        binding.btnGrantStorage.setOnClickListener { requestStoragePermission() }
        binding.btnStartPatch.setOnClickListener { startPatchJob() }

        binding.btnCopyLog.setOnClickListener {
            val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
            cm.setPrimaryClip(ClipData.newPlainText("FrameworkForge Log", binding.tvLog.text))
            Toast.makeText(this, "Log copied to clipboard", Toast.LENGTH_SHORT).show()
        }
    }

    private fun currentConfig(): PatchConfig {
        val mode = when (binding.rgAttestationMode.checkedRadioButtonId) {
            R.id.rbNative -> AttestationMode.NATIVE
            R.id.rbNoAttestation -> AttestationMode.NONE
            else -> AttestationMode.IN_FRAMEWORK
        }
        val folder = binding.etOutputFolder.text?.toString()?.trim().orEmpty().ifEmpty { "FrameworkForge_Out" }
        return PatchConfig(
            attestationMode = mode,
            enableFlagSecure = binding.cbFlagSecure.isChecked,
            enableNotifCore = binding.cbNotifCore.isChecked,
            enablePowerKeeper = binding.cbPowerKeeper.isChecked,
            addSpoofMenu = binding.cbSettingsSpoofMenu.isChecked,
            includePhotosMenu = binding.cbSettingsPhotos.isChecked,
            includeAppSpoofMenu = binding.cbSettingsAppSpoof.isChecked,
            includeFlagSecureInSpoofMenu = binding.cbSettingsFlagSecureSub.isChecked,
            addStandaloneFlagSecureMenu = binding.cbSettingsFlagSecureStandalone.isChecked,
            addNotifMenu = binding.cbSettingsNotifMenu.isChecked,
            outputRaw = binding.cbOutRaw.isChecked,
            outputModuleZip = binding.cbOutModule.isChecked,
            outputTwrpZip = binding.cbOutTwrp.isChecked,
            outputFolderName = folder
        )
    }

    private fun hasStoragePermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            Environment.isExternalStorageManager()
        } else {
            ContextCompat.checkSelfPermission(this, Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED
        }
    }

    private fun requestStoragePermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            try {
                val intent = Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION).apply {
                    data = Uri.parse("package:$packageName")
                }
                startActivity(intent)
            } catch (_: Throwable) {
                startActivity(Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION))
            }
        } else {
            legacyStorageLauncher.launch(
                arrayOf(
                    Manifest.permission.READ_EXTERNAL_STORAGE,
                    Manifest.permission.WRITE_EXTERNAL_STORAGE
                )
            )
        }
    }

    private fun openPicker(slot: InputSlot) {
        activePickSlot = slot
        filePicker.launch(arrayOf("*/*"))
    }

    private fun queryDisplayName(uri: Uri, fallback: String): String {
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
            if (c.moveToFirst()) {
                val idx = c.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                if (idx >= 0) {
                    val name = c.getString(idx)
                    if (!name.isNullOrBlank()) return name
                }
            }
        }
        return fallback
    }

    private fun copyUriToCache(slot: InputSlot, uri: Uri) {
        lifecycleScope.launch {
            val statusTv = statusViewFor(slot)
            statusTv.text = "Copying..."
            try {
                val displayName = queryDisplayName(uri, slot.defaultName)
                val dst = withContext(Dispatchers.IO) {
                    val dir = File(cacheDir, "ff_inputs").apply { mkdirs() }
                    val out = File(dir, slot.defaultName)
                    contentResolver.openInputStream(uri)?.use { ins ->
                        FileOutputStream(out).use { outs -> ins.copyTo(outs, 64 * 1024) }
                    } ?: error("Cannot read file")
                    out
                }
                pickedFiles[slot] = dst
                val mb = dst.length() / (1024.0 * 1024.0)
                pickedLabels[slot] = String.format("%s (%.1f MB)", displayName, mb)
                updateUiState()
            } catch (t: Throwable) {
                Toast.makeText(this@MainActivity, "Failed to read file: ${t.message}", Toast.LENGTH_LONG).show()
                updateUiState()
            }
        }
    }

    private fun autoPullFromRunningRom() {
        val cfg = currentConfig()
        val needed = buildList {
            if (cfg.needsFrameworkJar) add(InputSlot.FRAMEWORK)
            if (cfg.needsServicesJar) add(InputSlot.SERVICES)
            if (cfg.needsMiuiServicesJar) add(InputSlot.MIUI_SERVICES)
            if (cfg.needsPowerKeeperApk) add(InputSlot.POWER_KEEPER)
            if (cfg.needsSettingsApk) add(InputSlot.SETTINGS)
        }
        if (needed.isEmpty()) {
            Toast.makeText(this, "No input files required.", Toast.LENGTH_SHORT).show()
            return
        }

        binding.btnAutoRoot.isEnabled = false
        lifecycleScope.launch {
            var pulled = 0
            try {
                withContext(Dispatchers.IO) {
                    val dir = File(cacheDir, "ff_inputs").apply { mkdirs() }
                    for (slot in needed) {
                        val out = File(dir, slot.defaultName)
                        val cmd = "cp -f '${slot.liveRomPath}' '${out.absolutePath}' && chmod 644 '${out.absolutePath}'"
                        val p = ProcessBuilder("su", "-c", cmd).redirectErrorStream(true).start()
                        val rc = p.waitFor()
                        if (rc != 0 || !out.isFile || out.length() == 0L) {
                            error("Failed to pull ${slot.defaultName} (root denied or file missing)")
                        }
                        pickedFiles[slot] = out
                        val mb = out.length() / (1024.0 * 1024.0)
                        pickedLabels[slot] = String.format("ROM: %s (%.1f MB)", slot.defaultName, mb)
                        pulled++
                    }
                }
                Toast.makeText(this@MainActivity, "Pulled $pulled file(s) from ROM.", Toast.LENGTH_SHORT).show()
            } catch (t: Throwable) {
                Toast.makeText(this@MainActivity, t.message ?: "Root unavailable", Toast.LENGTH_LONG).show()
            } finally {
                binding.btnAutoRoot.isEnabled = true
                updateUiState()
            }
        }
    }

    private fun statusViewFor(slot: InputSlot): TextView = when (slot) {
        InputSlot.FRAMEWORK -> binding.tvFrameworkStatus
        InputSlot.SERVICES -> binding.tvServicesStatus
        InputSlot.MIUI_SERVICES -> binding.tvMiuiServicesStatus
        InputSlot.POWER_KEEPER -> binding.tvPowerKeeperStatus
        InputSlot.SETTINGS -> binding.tvSettingsStatus
    }

    private fun updateSlotRow(slot: InputSlot, row: View, required: Boolean) {
        row.visibility = if (required) View.VISIBLE else View.GONE
        val tv = statusViewFor(slot)
        val lbl = pickedLabels[slot]
        if (lbl != null && pickedFiles[slot]?.isFile == true) {
            tv.text = lbl
            tv.setTextColor(ContextCompat.getColor(this, R.color.ff_status_ok))
        } else {
            tv.text = "Not selected"
            tv.setTextColor(ContextCompat.getColor(this, R.color.ff_status_missing))
        }
    }

    private fun updateUiState() {
        val cfg = currentConfig()
        val running = PatcherService.state.value.isRunning

        val hasSpoof = cfg.hasSpoofMode
        val hasCn = cfg.hasAnyCnMod

        binding.cbSettingsSpoofMenu.visibility = if (hasSpoof) View.VISIBLE else View.GONE
        binding.layoutSpoofMenuSubOptions.visibility =
            if (hasSpoof && binding.cbSettingsSpoofMenu.isChecked) View.VISIBLE else View.GONE
        binding.cbSettingsFlagSecureSub.visibility =
            if (hasSpoof && binding.cbSettingsSpoofMenu.isChecked && cfg.enableFlagSecure) View.VISIBLE else View.GONE
        binding.cbSettingsFlagSecureStandalone.visibility =
            if (!hasSpoof && cfg.enableFlagSecure) View.VISIBLE else View.GONE
        binding.cbSettingsNotifMenu.visibility = if (hasCn) View.VISIBLE else View.GONE

        val anyMenuOptionVisible = hasSpoof || cfg.enableFlagSecure || hasCn
        binding.tvSettingsMenuHint.visibility = if (anyMenuOptionVisible) View.GONE else View.VISIBLE

        updateSlotRow(InputSlot.FRAMEWORK, binding.rowFramework, cfg.needsFrameworkJar)
        updateSlotRow(InputSlot.SERVICES, binding.rowServices, cfg.needsServicesJar)
        updateSlotRow(InputSlot.MIUI_SERVICES, binding.rowMiuiServices, cfg.needsMiuiServicesJar)
        updateSlotRow(InputSlot.POWER_KEEPER, binding.rowPowerKeeper, cfg.needsPowerKeeperApk)
        updateSlotRow(InputSlot.SETTINGS, binding.rowSettings, cfg.needsSettingsApk)

        val anyInput = cfg.needsFrameworkJar || cfg.needsServicesJar || cfg.needsMiuiServicesJar ||
            cfg.needsPowerKeeperApk || cfg.needsSettingsApk
        binding.tvNoInputsNeeded.visibility = if (anyInput) View.GONE else View.VISIBLE

        val folderClean = cfg.outputFolderName.trim().ifEmpty { "FrameworkForge_Out" }
        binding.tvOutputPreview.text = "Output: /sdcard/$folderClean/"

        val storageOk = hasStoragePermission()
        binding.btnGrantStorage.visibility = if (storageOk) View.GONE else View.VISIBLE

        val inputsReady = (!cfg.needsFrameworkJar || pickedFiles[InputSlot.FRAMEWORK]?.isFile == true) &&
            (!cfg.needsServicesJar || pickedFiles[InputSlot.SERVICES]?.isFile == true) &&
            (!cfg.needsMiuiServicesJar || pickedFiles[InputSlot.MIUI_SERVICES]?.isFile == true) &&
            (!cfg.needsPowerKeeperApk || pickedFiles[InputSlot.POWER_KEEPER]?.isFile == true) &&
            (!cfg.needsSettingsApk || pickedFiles[InputSlot.SETTINGS]?.isFile == true)

        binding.btnStartPatch.isEnabled = !running && storageOk && cfg.hasAnyFeature && cfg.hasAnyOutput && inputsReady
    }

    private fun startPatchJob() {
        val cfg = currentConfig()
        val inputs = InputFiles(
            frameworkJar = pickedFiles[InputSlot.FRAMEWORK],
            servicesJar = pickedFiles[InputSlot.SERVICES],
            miuiServicesJar = pickedFiles[InputSlot.MIUI_SERVICES],
            powerKeeperApk = pickedFiles[InputSlot.POWER_KEEPER],
            settingsApk = pickedFiles[InputSlot.SETTINGS]
        )
        PatcherService.start(this, cfg, inputs)
    }

    private fun observePatcherState() {
        lifecycleScope.launch {
            repeatOnLifecycle(Lifecycle.State.STARTED) {
                PatcherService.state.collect { s ->
                    binding.progressBar.progress = s.progress
                    binding.tvStage.text = s.stage
                    binding.tvLog.text = s.logs
                    binding.scrollLog.post { binding.scrollLog.fullScroll(ScrollView.FOCUS_DOWN) }
                    updateUiState()
                }
            }
        }
    }
}
