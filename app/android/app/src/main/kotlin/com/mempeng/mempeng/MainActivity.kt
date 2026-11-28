package com.mempeng.mempeng

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "mempeng/blocker")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "hasPermission" -> result.success(FocusBlocker.hasPermission(this))
                    "requestPermission" -> {
                        FocusBlocker.requestPermission(this)
                        result.success(null)
                    }
                    "start" -> {
                        val endAt = (call.argument<Number>("endAtMillis") ?: 0).toLong()
                        result.success(FocusBlocker.start(this, endAt))
                    }
                    "stop" -> {
                        FocusBlocker.stop(this)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
