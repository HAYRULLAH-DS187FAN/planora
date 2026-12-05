package com.example.planlama

import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import androidx.core.app.NotificationCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channel = "planora/notifications"
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel).setMethodCallHandler { call, result ->
            if (call.method == "showCountdown") {
                showCountdown(call.argument<String>("title") ?: "Sıradaki program", call.argument<String>("text") ?: "")
                result.success(true)
            } else result.notImplemented()
        }
    }
    private fun showCountdown(title: String, text: String) {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        val channelId = "planora_countdown"
        manager.createNotificationChannel(NotificationChannel(channelId, "Planora geri sayım", NotificationManager.IMPORTANCE_LOW))
        val notification = NotificationCompat.Builder(this, channelId).setSmallIcon(android.R.drawable.ic_popup_reminder).setContentTitle(title).setContentText(text).setOngoing(true).setCategory(NotificationCompat.CATEGORY_EVENT).build()
        manager.notify(1001, notification)
    }
}
