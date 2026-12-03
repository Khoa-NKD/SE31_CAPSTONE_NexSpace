package com.example.app

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
  private val channelName = "nexspace/location"
  private val locationRequestCode = 4001
  private var pendingResult: MethodChannel.Result? = null

  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
      .setMethodCallHandler { call, result ->
        if (call.method == "getCurrentLocation") {
          handleGetCurrentLocation(result)
        } else {
          result.notImplemented()
        }
      }
  }

  private fun handleGetCurrentLocation(result: MethodChannel.Result) {
    if (hasLocationPermission()) {
      result.success(readLastKnownCoordinates())
      return
    }
    if (pendingResult != null) {
      result.success(null)
      return
    }
    pendingResult = result
    ActivityCompat.requestPermissions(
      this,
      arrayOf(
        Manifest.permission.ACCESS_FINE_LOCATION,
        Manifest.permission.ACCESS_COARSE_LOCATION
      ),
      locationRequestCode
    )
  }

  override fun onRequestPermissionsResult(
    requestCode: Int,
    permissions: Array<out String>,
    grantResults: IntArray
  ) {
    super.onRequestPermissionsResult(requestCode, permissions, grantResults)
    if (requestCode == locationRequestCode) {
      val callback = pendingResult
      pendingResult = null
      if (hasLocationPermission()) {
        callback?.success(readLastKnownCoordinates())
      } else {
        callback?.success(null)
      }
    }
  }

  private fun hasLocationPermission(): Boolean {
    val fine = ContextCompat.checkSelfPermission(
      this,
      Manifest.permission.ACCESS_FINE_LOCATION
    ) == PackageManager.PERMISSION_GRANTED
    val coarse = ContextCompat.checkSelfPermission(
      this,
      Manifest.permission.ACCESS_COARSE_LOCATION
    ) == PackageManager.PERMISSION_GRANTED
    return fine || coarse
  }

  @Suppress("MissingPermission")
  private fun readLastKnownCoordinates(): Map<String, Double>? {
    val manager = getSystemService(Context.LOCATION_SERVICE) as? LocationManager ?: return null
    val providers = listOf(
      LocationManager.GPS_PROVIDER,
      LocationManager.NETWORK_PROVIDER,
      LocationManager.PASSIVE_PROVIDER
    )
    var best: Location? = null
    for (provider in providers) {
      if (!manager.isProviderEnabled(provider)) continue
      val candidate = manager.getLastKnownLocation(provider) ?: continue
      if (best == null || candidate.time > best.time) {
        best = candidate
      }
    }
    return best?.let {
      mapOf("lat" to it.latitude, "lng" to it.longitude)
    }
  }
}
