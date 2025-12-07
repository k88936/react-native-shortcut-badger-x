# react-native-shortcut-badger-x

Lightweight cross‑platform badge API for React Native using ShortcutBadgerX on Android and native badge support on iOS.

• Android: sets the app icon badge via the launcher (where supported) using ShortcutBadgerX.
• iOS: sets `applicationIconBadgeNumber` (on iOS 16+ uses `UNUserNotificationCenter.setBadgeCount`).

![set to 300](docs/shotmd-20251207-102450.jpeg)
![clear](docs/shotmd-20251207-102507.jpeg)

## Usage
There is a demo in `/example`

```ts
import {setBadgeCountAsync } from 'react-native-shortcut-badger-x';

// Set the badge (0 clears it)
await setBadgeCountAsync(5);

// Clear
await setBadgeCountAsync(0);
```

## Refer
[ShortcutBadger](https://github.com/leolin310148/ShortcutBadger)  
[ShortcutBadgerX](https://github.com/rlgo/ShortcutBadgerX)  
[expo-notifications](https://www.npmjs.com/package/expo-notifications)  
