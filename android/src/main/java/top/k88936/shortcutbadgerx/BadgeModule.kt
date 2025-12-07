package top.k88936.shortcutbadgerx

import com.facebook.react.bridge.Promise
import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.bridge.ReactContextBaseJavaModule
import com.facebook.react.bridge.ReactMethod

class ShortcutBadgerXModule(private val reactContext: ReactApplicationContext) : ReactContextBaseJavaModule(reactContext) {
  override fun getName(): String = "ShortcutBadgerX"

  @ReactMethod
  fun setBadgeCountAsync(badgeCount: Int, promise: Promise) {
    val ok = BadgeHelper.setBadgeCount(reactContext.applicationContext, badgeCount)
    promise.resolve(ok)
  }
}
