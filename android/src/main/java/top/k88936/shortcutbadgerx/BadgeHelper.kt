package top.k88936.shortcutbadgerx

import android.content.Context
import android.util.Log
import me.leolin.shortcutbadger.ShortcutBadgeException
import me.leolin.shortcutbadger.ShortcutBadger

object BadgeHelper {
  fun setBadgeCount(context: Context, badgeCount: Int): Boolean {
    return try {
      if (badgeCount == 0) {
        val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as android.app.NotificationManager
        notificationManager.cancelAll()
      }
      ShortcutBadger.applyCountOrThrow(context.applicationContext, badgeCount)
      true
    } catch (e: ShortcutBadgeException) {
      Log.d("react-native-shortcut-badger-x", "Could not have set badge count: ${e.message}", e)
      e.printStackTrace()
      false
    }
  }
}
