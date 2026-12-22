# Background location — preparation (not activated, not validated)

Tracking is foreground-only in every normal build. This describes what is
prepared and what must be done before it can be switched on.

## Conditions, all required

1. Build made with `--dart-define=NOKI_BACKGROUND_GPS=true`.
2. Supported platform: Android **debug** builds, or iOS with the plist key below.
3. The driver switched on *Background tracking* in Profile. Off by default,
   switched off again at logout.
4. A ride or an out-for-delivery mission is active. Idle availability is never
   tracked in the background.

## When it stops

- The ride or mission ends (re-checked with the backend every 60 s while in the
  background).
- Logout, session expiry, or the driver switching the option off.
- Location permission revoked or GPS switched off.

## Cadence and data

Publishes at most every 20 s, after 15 m of movement. Only real device
positions are sent. Nothing is stored on the device and positions are not
logged. Failed pings are dropped, not queued.

## Android

Uses a `location` foreground service with a persistent notification, started
while the app is visible. `ACCESS_BACKGROUND_LOCATION` is **not** requested.
`FOREGROUND_SERVICE` and `FOREGROUND_SERVICE_LOCATION` are declared in the debug
manifest only. To enable release builds:

- move both permissions to `src/main/AndroidManifest.xml`;
- decide whether to request `POST_NOTIFICATIONS` (Android 13+; without it the
  service runs but its notification may be hidden);
- relax the `kDebugMode` condition in `background_tracking.dart`;
- complete the Google Play foreground-service and location declarations.

## iOS

Before building with the flag, add to `ios/Runner/Info.plist` (without it the
app crashes when background updates are requested):

```xml
<key>UIBackgroundModes</key>
<array>
  <string>location</string>
</array>
```

"When In Use" authorisation is enough; the blue location indicator is shown.
App Store review requires a justification of the background mode.

## Physical-device checks required before activation

- Updates continue with the screen locked and the app in the background, on
  Android 14+ (including an aggressive OEM battery manager) and on iOS.
- The notification / indicator appears and disappears with the ride.
- Stops after: ride completed in-app, ride cancelled by the backend, logout,
  option off, permission revoked, app swiped away.
- Battery drain over a full shift.
- Token expiry while in the background.
- Privacy notice and data-retention period agreed for background positions.
