package com.example.secret_flashlight_plugin

import android.content.Context
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** SecretFlashlightPlugin */
class SecretFlashlightPlugin: FlutterPlugin, MethodCallHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private lateinit var channel : MethodChannel
  private lateinit var applicationContext: Context
  private var isTorchOn: Boolean = false

  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    applicationContext = flutterPluginBinding.applicationContext
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "secret_flashlight_plugin")
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
      "onLight" -> setFlashlight(turnOn = true, result = result)
      "offLight" -> setFlashlight(turnOn = false, result = result)
      "toggleLight" -> setFlashlight(turnOn = !isTorchOn, result = result)
      else -> result.notImplemented()
    }
  }

  private fun setFlashlight(turnOn: Boolean, result: Result) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) {
      result.error("UNSUPPORTED_ANDROID_VERSION", "Flashlight requires Android 6.0+", null)
      return
    }

    try {
      val cameraManager = applicationContext.getSystemService(Context.CAMERA_SERVICE) as CameraManager
      val cameraId = findFlashCameraId(cameraManager)

      if (cameraId == null) {
        result.error("FLASH_NOT_AVAILABLE", "Flashlight is not available on this device", null)
        return
      }

      cameraManager.setTorchMode(cameraId, turnOn)
      isTorchOn = turnOn
      result.success(null)
    } catch (securityException: SecurityException) {
      result.error("PERMISSION_DENIED", "Camera permission is required for flashlight", null)
    } catch (exception: Exception) {
      result.error("FLASHLIGHT_ERROR", exception.message, null)
    }
  }

  private fun findFlashCameraId(cameraManager: CameraManager): String? {
    cameraManager.cameraIdList.forEach { cameraId ->
      val characteristics = cameraManager.getCameraCharacteristics(cameraId)
      val hasFlash = characteristics.get(CameraCharacteristics.FLASH_INFO_AVAILABLE) == true
      if (hasFlash) {
        return cameraId
      }
    }

    return null
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M && isTorchOn) {
      try {
        val cameraManager = applicationContext.getSystemService(Context.CAMERA_SERVICE) as CameraManager
        val cameraId = findFlashCameraId(cameraManager)
        if (cameraId != null) {
          cameraManager.setTorchMode(cameraId, false)
        }
      } catch (_: Exception) {
        // Ignore cleanup failures while detaching plugin.
      }
    }

    channel.setMethodCallHandler(null)
  }
}
