package com.frameworkforge.patcher

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.os.PowerManager
import androidx.core.app.NotificationCompat
import com.frameworkforge.patcher.engine.PatchLogger
import com.frameworkforge.patcher.engine.PatchOrchestrator
import com.frameworkforge.patcher.model.InputFiles
import com.frameworkforge.patcher.model.PatchConfig
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

data class PatchState(
    val isRunning: Boolean = false,
    val progress: Int = 0,
    val stage: String = "Siap",
    val logs: String = "FrameworkForge Patcher siap dijalankan.\n",
    val finishedSuccess: Boolean? = null,
    val outputPath: String? = null
)

class PatcherService : Service() {

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private var wakeLock: PowerManager.WakeLock? = null

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        ensureChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val job = pendingJob ?: run {
            stopSelf(startId)
            return START_NOT_STICKY
        }
        pendingJob = null

        val notif = buildNotification(0, "Memulai patching...")
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(NOTIF_ID, notif, ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC)
        } else {
            startForeground(NOTIF_ID, notif)
        }

        val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
        wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "FrameworkForge::PatchLock").apply {
            acquire(20 * 60 * 1000L)
        }

        _state.value = PatchState(
            isRunning = true,
            progress = 0,
            stage = "Mempersiapkan...",
            logs = ""
        )

        val logger = object : PatchLogger {
            override fun log(message: String) {
                _state.update { s -> s.copy(logs = s.logs + message + "\n") }
            }

            override fun progress(percent: Int, stage: String) {
                _state.update { s -> s.copy(progress = percent, stage = stage) }
                updateNotification(percent, stage)
            }
        }

        scope.launch {
            try {
                val outDir = PatchOrchestrator.run(applicationContext, job.first, job.second, logger)
                _state.update {
                    it.copy(
                        isRunning = false,
                        progress = 100,
                        stage = "Selesai: ${outDir.name}",
                        finishedSuccess = true,
                        outputPath = outDir.absolutePath
                    )
                }
                updateNotification(100, "Selesai! Output: ${outDir.name}")
            } catch (t: Throwable) {
                logger.log("[ERR] ${t.message ?: t.javaClass.simpleName}")
                _state.update {
                    it.copy(
                        isRunning = false,
                        stage = "Gagal: ${t.message ?: t.javaClass.simpleName}",
                        finishedSuccess = false
                    )
                }
                updateNotification(0, "Patching gagal")
            } finally {
                try {
                    if (wakeLock?.isHeld == true) wakeLock?.release()
                } catch (_: Throwable) {}
                stopForeground(STOP_FOREGROUND_DETACH)
                stopSelf(startId)
            }
        }

        return START_NOT_STICKY
    }

    override fun onDestroy() {
        scope.cancel()
        try {
            if (wakeLock?.isHeld == true) wakeLock?.release()
        } catch (_: Throwable) {}
        super.onDestroy()
    }

    private fun ensureChannel() {
        val nm = getSystemService(NotificationManager::class.java) ?: return
        val ch = NotificationChannel(
            CHANNEL_ID,
            getString(R.string.notif_channel_name),
            NotificationManager.IMPORTANCE_LOW
        ).apply {
            description = getString(R.string.notif_channel_desc)
        }
        nm.createNotificationChannel(ch)
    }

    private fun buildNotification(progress: Int, stage: String): Notification {
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle(getString(R.string.app_name))
            .setContentText(stage)
            .setProgress(100, progress, false)
            .setOngoing(true)
            .build()
    }

    private fun updateNotification(progress: Int, stage: String) {
        val nm = getSystemService(NotificationManager::class.java) ?: return
        nm.notify(NOTIF_ID, buildNotification(progress, stage))
    }

    companion object {
        private const val CHANNEL_ID = "ff_patcher_channel"
        private const val NOTIF_ID = 1001

        @Volatile
        private var pendingJob: Pair<PatchConfig, InputFiles>? = null

        private val _state = MutableStateFlow(PatchState())
        val state: StateFlow<PatchState> = _state.asStateFlow()

        fun start(context: Context, config: PatchConfig, inputs: InputFiles) {
            pendingJob = config to inputs
            val intent = Intent(context, PatcherService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }
    }
}
