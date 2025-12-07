#import <React/RCTBridgeModule.h>
#import <UserNotifications/UserNotifications.h>
#import <UIKit/UIKit.h>

@interface ShortcutBadgerX : NSObject <RCTBridgeModule>
@end

@implementation ShortcutBadgerX

RCT_EXPORT_MODULE();

RCT_REMAP_METHOD(getBadgeCountAsync,
                 getBadgeCountAsyncWithResolver:(RCTPromiseResolveBlock)resolve
                 rejecter:(RCTPromiseRejectBlock)reject)
{
  dispatch_async(dispatch_get_main_queue(), ^{
    resolve(@([UIApplication sharedApplication].applicationIconBadgeNumber));
  });
}

RCT_REMAP_METHOD(setBadgeCountAsync,
                 setBadgeCountAsyncWithCount:(nonnull NSNumber *)badgeCount
                 resolver:(RCTPromiseResolveBlock)resolve
                 rejecter:(RCTPromiseRejectBlock)reject)
{
  if (@available(iOS 16.0, *)) {
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    [center getNotificationSettingsWithCompletionHandler:^(UNNotificationSettings *settings) {
      if (settings.badgeSetting == UNNotificationSettingEnabled) {
        [center setBadgeCount:badgeCount.integerValue withCompletionHandler:^(NSError * _Nullable error) {
          resolve(@(error == nil));
        }];
      } else {
        resolve(@(NO));
      }
    }];
  } else {
    dispatch_async(dispatch_get_main_queue(), ^{
      [UIApplication sharedApplication].applicationIconBadgeNumber = badgeCount.integerValue;
      resolve(@(YES));
    });
  }
}

@end
