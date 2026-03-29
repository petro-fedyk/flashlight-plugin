package com.example.iot_torch_plugin

import android.content.Context
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** IotTorchPlugin */
class IotTorchPlugin :
    FlutterPlugin,
    MethodCallHandler {

    private lateinit var channel: MethodChannel
    private lateinit var cameraManager: CameraManager
    private var cameraId: String? = null
    private var isTorchOn = false

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, "iot_torch_plugin")
        channel.setMethodCallHandler(this)

        val context = binding.applicationContext
        cameraManager = context.getSystemService(Context.CAMERA_SERVICE) as CameraManager
        cameraId = findBackCameraWithFlash(cameraManager)
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "toggleTorch" -> toggleTorch(result)
            else -> result.notImplemented()
        }
    }

    private fun toggleTorch(result: Result) {
        val id = cameraId
        if (id == null) {
            result.error("NO_CAMERA", "No camera with flash available", null)
            return
        }

        try {
            isTorchOn = !isTorchOn
            cameraManager.setTorchMode(id, isTorchOn)
            result.success(isTorchOn)
        } catch (e: Exception) {
            result.error("TORCH_ERROR", e.message, null)
        }
    }

    private fun findBackCameraWithFlash(manager: CameraManager): String? {
        return try {
            manager.cameraIdList.firstOrNull { id ->
                val characteristics = manager.getCameraCharacteristics(id)
                val hasFlash =
                    characteristics.get(
                        CameraCharacteristics.FLASH_INFO_AVAILABLE,
                    ) == true
                val lensFacing =
                    characteristics.get(CameraCharacteristics.LENS_FACING)
                hasFlash &&
                    lensFacing == CameraCharacteristics.LENS_FACING_BACK
            } ?: manager.cameraIdList.firstOrNull()
        } catch (_: Exception) {
            null
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
