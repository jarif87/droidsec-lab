# Phase 1 — Authorization, Baseline and Asset Inventory

**Mobile penetration testing report | Evidence-based baseline**

**Assessment date:** 19 December 2026 (security settings report: 07:42:43 AM EST)  
**Status:** Baseline collected; authorization gate NOT CLEARED.  
**Classification:** Confidential — device security information.

## 1. Objective and scope

Establish device identity, record security posture and inventory installed packages before active testing. The supplied evidence supports local ADB baseline collection only. Written authorization, approved application identifiers, test Wi-Fi details, exclusions agreed by the owner and recoverable backup confirmation were not supplied. Proposed exclusions pending approval: third-party services, production accounts, other devices and networks. Inventory does not authorize testing any listed app.

## 2. Serial command register

All 26 command occurrences from the supplied Phase 1 procedure are listed in procedure order, including repeated ADB status checks. This is a reconstruction, not a shell-history transcript. The seven commands in evidence 09 are explicitly logged; other ADB commands are corroborated by matching outputs or headings. Exact redirections, wrappers, additional commands and chronological execution order cannot be independently verified. Uploaded filenames differ from the procedure destinations. No additional commands are represented as executed.

### 01. `mkdir -p mobile-pentest/{01-baseline,02-attack-surface,03-app-audit,04-network,05-report}`

```bash
mkdir -p mobile-pentest/{01-baseline,02-attack-surface,03-app-audit,04-network,05-report}
```

**Evidence status:** Not verified.  
**Result:** No directory listing supplied.

### 02. `date -Is | tee mobile-pentest/test-start.txt`

```bash
date -Is | tee mobile-pentest/test-start.txt
```

**Evidence status:** Not verified.  
**Result:** No test-start.txt supplied; security report has its own timestamp.

### 03. `adb devices -l`

```bash
adb devices -l
```

**Evidence status:** Corroborated.  
**Result:** One connected USB device in device state; model RMX1993.

### 04. `adb shell getprop ro.product.manufacturer`

```bash
adb shell getprop ro.product.manufacturer
```

**Evidence status:** Corroborated.  
**Result:** realme

### 05. `adb shell getprop ro.product.model`

```bash
adb shell getprop ro.product.model
```

**Evidence status:** Corroborated.  
**Result:** RMX1993

### 06. `adb shell getprop ro.build.version.release`

```bash
adb shell getprop ro.build.version.release
```

**Evidence status:** Corroborated.  
**Result:** 11

### 07. `adb shell getprop ro.build.version.sdk`

```bash
adb shell getprop ro.build.version.sdk
```

**Evidence status:** Corroborated.  
**Result:** 30

### 08. `adb shell getprop ro.build.version.security_patch`

```bash
adb shell getprop ro.build.version.security_patch
```

**Evidence status:** Corroborated.  
**Result:** 2021-10-05

### 09. `adb shell getprop ro.build.fingerprint`

```bash
adb shell getprop ro.build.fingerprint
```

**Evidence status:** Corroborated.  
**Result:** realme/RMX1993EEA/RMX1993L1:11/RKQ1.201112.002/1639416071285:user/release-keys

### 10. `adb shell getprop ro.boot.verifiedbootstate`

```bash
adb shell getprop ro.boot.verifiedbootstate
```

**Evidence status:** Corroborated.  
**Result:** green

### 11. `adb shell getprop ro.boot.flash.locked`

```bash
adb shell getprop ro.boot.flash.locked
```

**Evidence status:** Corroborated.  
**Result:** 1

### 12. `adb shell getprop`

```bash
adb shell getprop > mobile-pentest/01-baseline/getprop.txt
```

**Evidence status:** Corroborated.  
**Result:** 02-getprop.txt; 1002 distinct property keys parsed.

### 13. `adb shell settings get global adb_enabled`

```bash
adb shell settings get global adb_enabled > mobile-pentest/01-baseline/adb-enabled.txt
```

**Evidence status:** Corroborated.  
**Result:** 03-adb-enabled.txt: 1.

### 14. `adb shell dumpsys device_policy`

```bash
adb shell dumpsys device_policy > mobile-pentest/01-baseline/device-policy.txt
```

**Evidence status:** Corroborated.  
**Result:** 04-device-policy.txt: no enabled admin listed for user 0; per-user encryption.

### 15. `adb shell pm list packages -3`

```bash
adb shell pm list packages -3 > mobile-pentest/01-baseline/third-party-packages.txt
```

**Evidence status:** Corroborated.  
**Result:** 05-third-party-packages.txt: 43 entries.

### 16. `adb shell pm list packages -f`

```bash
adb shell pm list packages -f > mobile-pentest/01-baseline/all-packages-paths.txt
```

**Evidence status:** Corroborated.  
**Result:** 06-all-packages-paths.txt: 358 entries.

### 17. `adb shell dumpsys package`

```bash
adb shell dumpsys package > mobile-pentest/01-baseline/package-dump.txt
```

**Evidence status:** Corroborated.  
**Result:** 07-package-dump.txt: full package manager dump.

### 18. `adb shell dumpsys package com.example.app`

```bash
adb shell dumpsys package com.example.app
```

**Evidence status:** Failed / corroborated.  
**Result:** 08-package-info.txt: Unable to find package: com.example.app.

### 19. `adb shell pm path com.example.app`

```bash
adb shell pm path com.example.app
```

**Evidence status:** No path returned.  
**Result:** 08-package-info.txt: APK PATH heading followed by no output; command inferred from procedure.

### 20. `adb shell settings get secure lock_screen_lock_after_timeout`

```bash
adb shell settings get secure lock_screen_lock_after_timeout
```

**Evidence status:** Explicitly logged.  
**Result:** 5000 ms (5 seconds)

### 21. `adb shell settings get secure accessibility_enabled`

```bash
adb shell settings get secure accessibility_enabled
```

**Evidence status:** Explicitly logged.  
**Result:** 0 (disabled)

### 22. `adb shell settings get global install_non_market_apps`

```bash
adb shell settings get global install_non_market_apps
```

**Evidence status:** Explicitly logged.  
**Result:** null (inconclusive legacy setting)

### 23. `adb shell settings get global development_settings_enabled`

```bash
adb shell settings get global development_settings_enabled
```

**Evidence status:** Explicitly logged.  
**Result:** 1 (enabled)

### 24. `adb shell settings get global adb_enabled`

```bash
adb shell settings get global adb_enabled
```

**Evidence status:** Explicitly logged.  
**Result:** 1 (enabled; repeated check)

### 25. `adb shell dumpsys user`

```bash
adb shell dumpsys user
```

**Evidence status:** Explicitly logged.  
**Result:** User 0 RUNNING_UNLOCKED; device managed false; no profile owner; four whitelist warnings.

### 26. `adb shell dumpsys diskstats`

```bash
adb shell dumpsys diskstats
```

**Evidence status:** Explicitly logged.  
**Result:** File-based Encryption: true; data/cache 56% free; system 16% free; 1 ms write latency.

## 3. Device baseline

| Attribute                         | Observed value                                                                   |
| --------------------------------- | -------------------------------------------------------------------------------- |
| `ro.product.manufacturer`         | `realme`                                                                         |
| `ro.product.model`                | `RMX1993`                                                                        |
| `ro.build.version.release`        | `11`                                                                             |
| `ro.build.version.sdk`            | `30`                                                                             |
| `ro.build.version.security_patch` | `2021-10-05`                                                                     |
| `ro.build.fingerprint`            | `realme/RMX1993EEA/RMX1993L1:11/RKQ1.201112.002/1639416071285:user/release-keys` |
| `ro.boot.verifiedbootstate`       | `green`                                                                          |
| `ro.boot.flash.locked`            | `1`                                                                              |
| `ro.boot.vbmeta.device_state`     | `locked`                                                                         |
| `ro.boot.veritymode`              | `enforcing`                                                                      |
| `ro.build.type`                   | `user`                                                                           |
| `ro.build.tags`                   | `release-keys`                                                                   |
| `ro.debuggable`                   | `0`                                                                              |
| `ro.secure`                       | `1`                                                                              |
| `ro.adb.secure`                   | `1`                                                                              |
| `ro.crypto.state`                 | `encrypted`                                                                      |
| `ro.crypto.type`                  | `file`                                                                           |
| `sys.usb.config`                  | `mtp,adb`                                                                        |
| `ro.vendor.build.security_patch`  | `2021-10-05`                                                                     |

Sources: 01-device-info.txt, 02-getprop.txt, 03-adb-enabled.txt, 04-device-policy.txt and 09-device-security-settings.txt. Device serial omitted from report body for privacy; retained in original evidence.

## 4. Asset inventory

- Third-party package entries: **43** (43 unique).
- All package/path entries: **358** (358 unique).
- Third-party entries absent from all-package list: **0**.
- Package-specific inspection did not succeed: `com.example.app` was a placeholder, not an installed target.

### 4.1 Complete third-party inventory

Versions and target SDK values are extracted from the Packages section of evidence 07, not from the failed placeholder query.

|   # | Package                                            | Version name                  | Target SDK |
| --: | -------------------------------------------------- | ----------------------------- | ---------: |
|   1 | `com.pathao.user`                                  | 12.0.8                        |         36 |
|   2 | `com.revanced.net.revancedmanager`                 | 3.6.21                        |         34 |
|   3 | `com.bKash.customerapp`                            | 7.4.0                         |         36 |
|   4 | `org.telegram.messenger`                           | 13.4.6                        |         36 |
|   5 | `com.mgoogle.android.gms`                          | 0.2.24.220220                 |         30 |
|   6 | `video.player.videoplayer`                         | 3.0.1                         |         36 |
|   7 | `photo.editor.photoeditor.photoeditorpro`          | 1.384.107                     |         30 |
|   8 | `com.media365ltd.doctime`                          | 0.30.11                       |         36 |
|   9 | `com.whatsapp`                                     | 2.26.49.97                    |         36 |
|  10 | `com.google.android.apps.authenticator2`           | 7.2                           |         37 |
|  11 | `com.global.foodpanda.android`                     | 26.50.0                       |         36 |
|  12 | `com.gamma.scan`                                   | 2.2.228                       |         36 |
|  13 | `com.google.android.verifier`                      | 1.0.991779013                 |         37 |
|  14 | `ch.deletescape.lawnchair.plah`                    | 2.0-2589                      |         28 |
|  15 | `com.tencent.ig`                                   | 4.7.0                         |         36 |
|  16 | `com.instagram.android`                            | 459.1.0.56.68                 |         37 |
|  17 | `com.daraz.android`                                | 9.42.3                        |         36 |
|  18 | `advanced.scientific.calculator.calc991.plus`      | 5.0.0.571                     |         29 |
|  19 | `com.snaptube.premium`                             | 7.66.1.76601001               |         35 |
|  20 | `com.instagram.barcelona`                          | 459.0.0.50.69                 |         37 |
|  21 | `com.google.android.apps.nbu.files`                | 1.13615.1043354034.0-release  |         37 |
|  22 | `app.morphe.android.youtube`                       | 21.20.405                     |         36 |
|  23 | `com.google.android.apps.bard`                     | 1.0.1029085851                |         37 |
|  24 | `com.google.android.apps.docs`                     | 2.26.502.0.all.alldpi         |         37 |
|  25 | `com.meld.app`                                     | 0.9.2                         |         36 |
|  26 | `com.google.android.contactkeys`                   | 1.507.1037753875              |         37 |
|  27 | `app.revanced.android.gms`                         | 0.3.13.2.250932               |         29 |
|  28 | `com.google.android.videos`                        | 4.24.17                       |         29 |
|  29 | `com.ubercab`                                      | 4.661.10004                   |         36 |
|  30 | `com.simplemobiletools.gallery.pro`                | 6.21.2                        |         29 |
|  31 | `com.dominos.bd`                                   | 2.5.4                         |         36 |
|  32 | `com.coloros.gamespaceui`                          | 4.6.7                         |         30 |
|  33 | `bd.com.upay.customer`                             | 2.15.2                        |         36 |
|  34 | `com.monotype.android.font.kapp.custom_1714429462` | 1.0                           |         16 |
|  35 | `com.google.android.apps.translate`                | 10.47.83.1045337667.6-release |         37 |
|  36 | `com.ibbl.cellfin`                                 | 3.9.17                        |         36 |
|  37 | `com.google.android.safetycore`                    | 1.0.1033537642                |         37 |
|  38 | `com.google.android.apps.work.clouddpc`            | 172.40.5 (11005880)           |         37 |
|  39 | `com.jndapp.iconpack.minimalist`                   | 8.5                           |         36 |
|  40 | `com.os.airforce`                                  | 15.96                         |         36 |
|  41 | `com.xodo.pdf.reader`                              | 11.5.0                        |         36 |
|  42 | `net.quetta.browser`                               | 2.2.6                         |         37 |
|  43 | `com.konasl.nagad`                                 | 2.1.13.01                     |         36 |

### 4.2 Complete package/path inventory

The following entries reproduce evidence 06. Package paths are sensitive local metadata.

```text
package:/my_stock/app/BackupAndRestore/BackupAndRestore.apk=com.coloros.backuprestore
package:/data/app/~~nvwmDlx7OQAe9hgQ5KvK5w==/com.pathao.user-OxJ41tP3v516zMJR-UgrMA==/base.apk=com.pathao.user
package:/apex/com.android.tethering/priv-app/TetheringGoogle/TetheringGoogle.apk=com.google.android.networkstack.tethering
package:/apex/com.android.apex.cts.shim/priv-app/CtsShimPriv/CtsShimPriv.apk=com.android.cts.priv.ctsshim
package:/data/app/~~ZZ0eybPXsp7lCyKRQST9dQ==/com.google.android.youtube-37xO2q4xOW88meQ2JEji8Q==/base.apk=com.google.android.youtube
package:/my_stock/priv-app/MDSService/MDSService.apk=com.coloros.apprecover
package:/system/system_ext/app/QColor/QColor.apk=com.qualcomm.qti.qcolor
package:/apex/com.android.extservices/priv-app/GoogleExtServices/GoogleExtServices.apk=com.google.android.ext.services
package:/vendor/app/com.qualcomm.qti.improvetouch.service/com.qualcomm.qti.improvetouch.service.apk=com.qualcomm.qti.improvetouch.service
package:/data/app/~~3Be9WqMKYOz3BjHE43QRfA==/com.revanced.net.revancedmanager-9WwDAMgPjDkoa7ZQtyQ1Hg==/base.apk=com.revanced.net.revancedmanager
package:/my_region/app/PhoneNOAreaInquireProvider/PhoneNOAreaInquireProvider.apk=com.coloros.phonenoareainquire
package:/system/system_ext/app/OppoPowerMonitor/OppoPowerMonitor.apk=com.oppo.oppopowermonitor
package:/system/system_ext/priv-app/TelephonyProvider/TelephonyProvider.apk=com.android.providers.telephony
package:/system/priv-app/DynamicSystemInstallationService/DynamicSystemInstallationService.apk=com.android.dynsystem
package:/data/app/~~v9yTO4ku6Sjsjn0FIEFVYw==/com.bKash.customerapp-ljMElrJ-AeQCUZBQRwEuLA==/base.apk=com.bKash.customerapp
package:/system/system_ext/priv-app/OppoWirelessSettings/OppoWirelessSettings.apk=com.coloros.wirelesssettings
package:/system/system_ext/app/CrashBox/CrashBox.apk=com.oplus.crashbox
package:/system/product/overlay/IconShapePebble/IconShapePebbleOverlay.apk=com.android.theme.icon.pebble
package:/data/app/~~W69NsdXDqM2B6Xi2mMk65A==/com.google.android.googlequicksearchbox-8zRf32rs-YxScFy-Rg_m4g==/base.apk=com.google.android.googlequicksearchbox
package:/apex/com.android.cellbroadcast/priv-app/GoogleCellBroadcastServiceModule/GoogleCellBroadcastServiceModule.apk=com.google.android.cellbroadcastservice
package:/my_stock/app/SmartSideBar/SmartSideBar.apk=com.coloros.smartsidebar
package:/system/priv-app/CalendarProvider/CalendarProvider.apk=com.android.providers.calendar
package:/my_region/overlay/OppoPermissionControllerOverlay/OppoPermissionControllerOverlay.apk=com.google.android.permissioncontroller.overlay.oppo
package:/data/app/~~PDogbArJV0qS-sjskewBKA==/org.telegram.messenger-11L_G0JhKwWAAQEDvgLmDQ==/base.apk=org.telegram.messenger
package:/system/priv-app/MediaProviderLegacy/MediaProviderLegacy.apk=com.android.providers.media
package:/my_stock/app/Karaoke/Karaoke.apk=com.coloros.karaoke
package:/system/system_ext/app/colorservice/colorservice.apk=com.qti.service.colorservice
package:/my_heytap/priv-app/GoogleOneTimeInitializer/GoogleOneTimeInitializer.apk=com.google.android.onetimeinitializer
package:/system/app/GoogleExtShared/GoogleExtShared.apk=com.google.android.ext.shared
package:/system/product/overlay/NavigationBarModeGesturalWideBack/NavigationBarModeGesturalOverlayWideBack.apk=com.android.internal.systemui.navbar.gestural_wide_back
package:/my_stock/app/Music/Music.apk=com.heytap.music
package:/system/system_ext/app/SimContact/SimContact.apk=com.qualcomm.qti.simcontacts
package:/system/system_ext/app/ModemTestMode/ModemTestMode.apk=com.qualcomm.qti.modemtestmode
package:/system/system_ext/priv-app/WallpaperCropper/WallpaperCropper.apk=com.android.wallpapercropper
package:/my_product/overlay/OplusWifiResource.apk=com.android.wifi.resources.overlay.oplus
package:/system/product/overlay/IconShapeVessel/IconShapeVesselOverlay.apk=com.android.theme.icon.vessel
package:/data/app/~~o-i0T83Nv562TuDUCw7feA==/com.mgoogle.android.gms-vMnvqWfWc-j-5BALagIwjw==/base.apk=com.mgoogle.android.gms
package:/system/product/overlay/AccentColorCinnamon/AccentColorCinnamonOverlay.apk=com.android.theme.color.cinnamon
package:/my_stock/app/GameSpace/GameSpace.apk=com.coloros.gamespace
package:/system/product/overlay/IconPackRoundedSystemUI/IconPackRoundedSystemUIOverlay.apk=com.android.theme.icon_pack.rounded.systemui
package:/data/app/~~QO5yddzoOmTgEcgQ_mcQLg==/video.player.videoplayer-vKgUEAWWC6exeVzERn3ZDA==/base.apk=video.player.videoplayer
package:/data/app/~~9gJOE65u91OJYBlmHACkXw==/photo.editor.photoeditor.photoeditorpro-xh3nlgdFnL2rakO75enkAw==/base.apk=photo.editor.photoeditor.photoeditorpro
package:/my_stock/app/AfterSalesService/AfterSalesService.apk=com.oppoex.afterservice
package:/system/system_ext/app/OTrace/OTrace.apk=com.oplus.onetrace
package:/system/product/overlay/IconShapeTaperedRect/IconShapeTaperedRectOverlay.apk=com.android.theme.icon.taperedrect
package:/data/app/~~wSHuTDB9PqO72Kl4jArNjg==/com.media365ltd.doctime-OZa952aiuD8ZdIe4GjJ4AQ==/base.apk=com.media365ltd.doctime
package:/my_stock/app/OppoOperationManualExp/OppoOperationManualExp.apk=com.oppo.operationManual
package:/system/system_ext/priv-app/OppoSimSettings/OppoSimSettings.apk=com.coloros.simsettings
package:/system/system_ext/app/OsCenter/OsCenter.apk=com.oplus.oscenter
package:/system/priv-app/ExternalStorageProvider/ExternalStorageProvider.apk=com.android.externalstorage
package:/system/system_ext/app/uimremoteclient/uimremoteclient.apk=com.qualcomm.uimremoteclient
package:/system/system_ext/app/HTMLViewer/HTMLViewer.apk=com.android.htmlviewer
package:/my_stock/app/HealthCheck/HealthCheck.apk=com.coloros.healthcheck
package:/data/app/~~3-IaVnhAW-nv1TboaMh1pA==/com.whatsapp-9_QcS3cWfSOPL1tVS86CyA==/base.apk=com.whatsapp
package:/system/system_ext/app/uceShimService/uceShimService.apk=com.qualcomm.qti.uceShimService
package:/system/app/CompanionDeviceManager/CompanionDeviceManager.apk=com.android.companiondevicemanager
package:/my_stock/app/OppoWeatherServiceEU/OppoWeatherServiceEU.apk=com.coloros.weather.service
package:/system/system_ext/priv-app/MmsService/MmsService.apk=com.android.mms.service
package:/system/system_ext/priv-app/DownloadProvider/DownloadProvider.apk=com.android.providers.downloads
package:/system/system_ext/priv-app/DownloaderCenterUI/DownloaderCenterUI.apk=com.coloros.providers.downloads.ui
package:/data/app/~~pF6R6y5xZA3lnzOZTg1FZw==/com.google.android.apps.authenticator2-nRt4T6mK55pM8oalLTnqWQ==/base.apk=com.google.android.apps.authenticator2
package:/data/app/~~Zz-241geSmPETI5rwih9Lw==/com.global.foodpanda.android-LNp8UnzoOQd9Sa9TnXAIzw==/base.apk=com.global.foodpanda.android
package:/system/system_ext/app/Athena/Athena.apk=com.coloros.athena
package:/my_product/overlay/oplus_framework_res_overlay.display.product.19672.apk=oplus.frameworkres.overlay.display.product
package:/data/app/~~epR9IAic4k3uyR7Z607wOA==/com.gamma.scan-GX5g9pWPM8TNawo2oR4Tqw==/base.apk=com.gamma.scan
package:/my_region/priv-app/BlackListApp/BlackListApp.apk=com.coloros.blacklistapp
package:/system/product/overlay/IconPackRoundedAndroid/IconPackRoundedAndroidOverlay.apk=com.android.theme.icon_pack.rounded.android
package:/vendor/app/CACertService/CACertService.apk=vendor.qti.hardware.cacert.server
package:/my_stock/priv-app/Omacp/Omacp.apk=com.mediatek.omacp
package:/system/system_ext/app/QtiTelephonyService/QtiTelephonyService.apk=com.qualcomm.qti.telephonyservice
package:/my_product/overlay/android_framework_res_overlay.display.product.19672.apk=android.frameworkres.overlay.display.product
package:/data/app/~~CGMoZxrZxrzCBYT2S6s4Kw==/com.google.android.verifier-OfYPPUJoEwipAefm9xNmwg==/base.apk=com.google.android.verifier
package:/my_stock/app/ColorLocationProxy/ColorLocationProxy.apk=com.coloros.locationproxy
package:/system/product/overlay/IconPackCircularThemePicker/IconPackCircularThemePickerOverlay.apk=com.android.theme.icon_pack.circular.themepicker
package:/system/system_ext/app/EidService/EidService.apk=com.oplus.eid
package:/vendor/app/IWlanService/IWlanService.apk=vendor.qti.iwlan
package:/my_heytap/priv-app/ConfigUpdater/ConfigUpdater.apk=com.google.android.configupdater
package:/my_stock/priv-app/SystemClone/SystemClone.apk=com.coloros.systemclone
package:/apex/com.android.mediaprovider/priv-app/MediaProviderGoogle/MediaProviderGoogle.apk=com.google.android.providers.media.module
package:/system/system_ext/app/WifiBackupAndRestore/WifiBackupAndRestore.apk=com.coloros.wifibackuprestore
package:/system/product/overlay/GooglePermissionControllerOverlay.apk=com.google.android.overlay.modules.permissioncontroller
package:/system/system_ext/app/LogKit/LogKit.apk=com.coloros.logkit
package:/system/system_ext/app/uimremoteserver/uimremoteserver.apk=com.qualcomm.uimremoteserver
package:/my_stock/app/OpenID/OpenID.apk=com.heytap.openid
package:/data/app/~~PvV0TzZQsfUzyuof5DlWMw==/ch.deletescape.lawnchair.plah-GujFyjHEe14TXe-rS9CP4g==/base.apk=ch.deletescape.lawnchair.plah
package:/system/system_ext/app/ConfURIDialer/ConfURIDialer.apk=com.qti.confuridialer
package:/my_stock/app/FocusMode/FocusMode.apk=com.coloros.focusmode
package:/system/product/overlay/FrameworksResCommonQva.apk=android.qvaoverlay.common
package:/data/app/~~1UoSvYMjOfiZ0iu1CCQiSw==/com.google.ar.core-2Le-qcPViFtOp-LPGCQ7oA==/base.apk=com.google.ar.core
package:/data/app/~~7RTHyu8g-tryBAcECI9YyA==/com.android.vending-5EEBQMSXXJA54HHPgRpIVw==/base.apk=com.android.vending
package:/system/app/PacProcessor/PacProcessor.apk=com.android.pacprocessor
package:/system/app/SimAppDialog/SimAppDialog.apk=com.android.simappdialog
package:/my_stock/priv-app/OShare/OShare.apk=com.coloros.oshare
package:/my_product/priv-app/daxService_v351/daxService_v351.apk=com.dolby.daxservice
package:/system/system_ext/priv-app/OppoExSystemService/OppoExSystemService.apk=com.coloros.exsystemservice
package:/system/system_ext/app/ColorEyeProtect/ColorEyeProtect.apk=com.coloros.eyeprotect
package:/system/system_ext/app/OppoGestureUI/OppoGestureUI.apk=com.coloros.gesture
package:/system/product/overlay/FrameworksResCommon.apk=android.overlay.common
package:/my_stock/app/SceneMode/SceneMode.apk=com.coloros.scenemode
package:/data/app/~~NfHw1TliQKn9_LQy7ZVaew==/com.tencent.ig-n_owqzHh7RXBjM6v-bY4Dg==/base.apk=com.tencent.ig
package:/system/product/overlay/DisplayCutoutEmulationHole/DisplayCutoutEmulationHoleOverlay.apk=com.android.internal.display.cutout.emulation.hole
package:/system/system_ext/app/CertInstaller/CertInstaller.apk=com.android.certinstaller
package:/system/product/overlay/AccentColorBlack/AccentColorBlackOverlay.apk=com.android.theme.color.black
package:/system/system_ext/priv-app/CarrierConfig/CarrierConfig.apk=com.android.carrierconfig
package:/data/app/~~xam4B_8yzOgmQRFlG6CTow==/com.google.android.marvin.talkback-l0HFerOTmen8m5OdAb_SwQ==/base.apk=com.google.android.marvin.talkback
package:/system/product/overlay/AccentColorGreen/AccentColorGreenOverlay.apk=com.android.theme.color.green
package:/system/product/overlay/AccentColorOcean/AccentColorOceanOverlay.apk=com.android.theme.color.ocean
package:/system/product/overlay/AccentColorSpace/AccentColorSpaceOverlay.apk=com.android.theme.color.space
package:/system/system_ext/app/WapiCertManage/WapiCertManage.apk=com.wapi.wapicertmanage
package:/system/product/overlay/NavigationBarMode3Button/NavigationBarMode3ButtonOverlay.apk=com.android.internal.systemui.navbar.threebutton
package:/my_heytap/priv-app/OobConfig/OobConfig.apk=com.google.android.apps.work.oobconfig
package:/system/system_ext/app/datastatusnotification/datastatusnotification.apk=com.qti.qualcomm.datastatusnotification
package:/my_stock/priv-app/OppoBootReg/OppoBootReg.apk=com.coloros.bootreg
package:/system/framework/framework-res.apk=android
package:/my_stock/priv-app/ColorScreenRecorder/ColorScreenRecorder.apk=com.coloros.screenrecorder
package:/my_region/priv-app/Contacts/Contacts.apk=com.android.contacts
package:/system/product/app/CallFeaturesSetting/CallFeaturesSetting.apk=com.qualcomm.qti.callfeaturessetting
package:/system/system_ext/priv-app/WfdService/WfdService.apk=com.qualcomm.wfd.service
package:/system/product/overlay/IconPackRoundedLauncher/IconPackRoundedLauncherOverlay.apk=com.android.theme.icon_pack.rounded.launcher
package:/system/system_ext/app/DeviceInfo/DeviceInfo.apk=com.qti.qualcomm.deviceinfo
package:/system/system_ext/app/OppoGuardElf/OppoGuardElf.apk=com.coloros.oppoguardelf
package:/my_region/priv-app/Mms/Mms.apk=com.android.mms
package:/system/priv-app/MtpService/MtpService.apk=com.android.mtp
package:/system/system_ext/app/NfcNci/NfcNci.apk=com.android.nfc
package:/system/priv-app/ONS/ONS.apk=com.android.ons
package:/system/system_ext/app/Stk/Stk.apk=com.android.stk
package:/system/priv-app/BackupRestoreConfirmation/BackupRestoreConfirmation.apk=com.android.backupconfirm
package:/my_product/overlay/CellBroadcastReceiverModuleOverlay.apk=com.google.android.cellbroadcastreceiver.overlay
package:/data/app/~~OKebYWXjQGqNcXErB_Q8bQ==/com.instagram.android-JdiRdvndTwFG3GjnCKcJfQ==/base.apk=com.instagram.android
package:/my_region/app/AssistantScreen/AssistantScreen.apk=com.coloros.assistantscreen
package:/my_stock/app/OppoPhoneActivation/OppoPhoneActivation.apk=com.coloros.activation
package:/system/system_ext/priv-app/ims/ims.apk=org.codeaurora.ims
package:/system/priv-app/StatementService/StatementService.apk=com.android.statementservice
package:/data/app/~~CoqarnxKANPsPY-N0kxs4w==/com.google.android.gm-QkNGQZ1p2JFIH6qrGrImuQ==/base.apk=com.google.android.gm
package:/vendor/overlay/FrameworksResTarget.apk=android.overlay.target
package:/my_stock/priv-app/PlayAutoInstallConfig/PlayAutoInstallConfig.apk=android.autoinstalls.config.oppo
package:/my_heytap/overlay/GmsConfigOverlayCommon/GmsConfigOverlayCommon.apk=com.google.android.overlay.gmsconfig.common
package:/system/system_ext/priv-app/SettingsIntelligence/SettingsIntelligence.apk=com.android.settings.intelligence
package:/system/product/overlay/NavigationBarModeGesturalExtraWideBack/NavigationBarModeGesturalOverlayExtraWideBack.apk=com.android.internal.systemui.navbar.gestural_extra_wide_back
package:/apex/com.android.permission/priv-app/GooglePermissionController/GooglePermissionController.apk=com.google.android.permissioncontroller
package:/system/system_ext/app/DynamicDDSService/DynamicDDSService.apk=com.qualcomm.qti.dynamicddsservice
package:/my_heytap/priv-app/SetupWizard/SetupWizard.apk=com.google.android.setupwizard
package:/data/app/~~D1s-nBkBubHBxBI_o20kiQ==/com.daraz.android-7wyNosLpM5_LgutbCUvXMQ==/base.apk=com.daraz.android
package:/system/system_ext/priv-app/qcrilmsgtunnel/qcrilmsgtunnel.apk=com.qualcomm.qcrilmsgtunnel
package:/my_stock/app/WellbeingAssistant/WellbeingAssistant.apk=com.realme.wellbeing
package:/system/system_ext/priv-app/SettingsProvider/SettingsProvider.apk=com.android.providers.settings
package:/system/priv-app/SharedStorageBackup/SharedStorageBackup.apk=com.android.sharedstoragebackup
package:/data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk=advanced.scientific.calculator.calc991.plus
package:/data/app/~~oh_-git7udF9Rn0JW-F1og==/com.facebook.services-Bz4Y0nIaYx8eqCtRP9OG2w==/base.apk=com.facebook.services
package:/system/system_ext/app/PrintSpooler/PrintSpooler.apk=com.android.printspooler
package:/my_heytap/overlay/GmsOverlay/GmsOverlay.apk=com.google.android.overlay.gms
package:/system/system_ext/app/NotificationCenter/NotificationCenter.apk=com.coloros.notificationmanager
package:/system/product/overlay/IconPackFilledSettings/IconPackFilledSettingsOverlay.apk=com.android.theme.icon_pack.filled.settings
package:/system/product/overlay/WifiResCommon.apk=com.android.wifi.resources.overlay.common
package:/system/product/overlay/GoogleExtServicesConfigOverlay.apk=com.google.android.overlay.modules.ext.services
package:/data/app/~~ggDyfdgxZwNvHGG9MWdNWw==/com.snaptube.premium-nhLKujfuP3vDi1dZfGP1aA==/base.apk=com.snaptube.premium
package:/my_region/priv-app/InCallUI/InCallUI.apk=com.android.incallui
package:/my_stock/app/OpenCapabilityService/OpenCapabilityService.apk=com.coloros.ocs.opencapabilityservice
package:/my_product/app/OppoDolbyService/OppoDolbyService.apk=com.oppo.multimedia.dolby
package:/system/system_ext/app/SecureElement/SecureElement.apk=com.android.se
package:/system/priv-app/InputDevices/InputDevices.apk=com.android.inputdevices
package:/data/app/~~Px1lCO19vc-VPr1KSAALQA==/com.google.android.apps.wellbeing-wlkxS18dbiNgqr-1pxflgQ==/base.apk=com.google.android.apps.wellbeing
package:/system/system_ext/app/FidoAsm/FidoAsm.apk=com.fido.asm
package:/my_region/priv-app/SmartDrive/SmartDrive.apk=com.coloros.smartdrive
package:/data/app/~~gadrs9Iqj5Dy5AeIndDQzA==/com.instagram.barcelona-bbTDkaxN_lYt6UmyEhJsxg==/base.apk=com.instagram.barcelona
package:/system/system_ext/priv-app/BuiltInPrintService/BuiltInPrintService.apk=com.android.bips
package:/system/system_ext/priv-app/dpmserviceapp/dpmserviceapp.apk=com.qti.dpmserviceapp
package:/data/app/~~c7KMGtn3GBp2Jltfy5pIoQ==/com.google.android.apps.nbu.files-xjBct3O5tpTPV-fmD4rgfw==/base.apk=com.google.android.apps.nbu.files
package:/system/priv-app/AppPlatform/AppPlatform.apk=com.heytap.appplatform
package:/system/system_ext/app/Shelper/Shelper.apk=com.daemon.shelper
package:/system/app/CaptivePortalLoginGoogle/CaptivePortalLoginGoogle.apk=com.google.android.captiveportallogin
package:/system/product/overlay/IconPackCircularSettings/IconPackCircularSettingsOverlay.apk=com.android.theme.icon_pack.circular.settings
package:/data/app/~~7nIApnLUX8MWwzf_kX0kRg==/com.google.android.accessibility.soundamplifier-Ci4Hq6RjvpvfwjkS81x82g==/base.apk=com.google.android.accessibility.soundamplifier
package:/my_heytap/overlay/GmsConfigOverlayComms/GmsConfigOverlayComms.apk=com.google.android.overlay.gmsconfig.comms
package:/data/app/~~uvh7f8Fo1FcOzFPEOUogsA==/app.morphe.android.youtube-cwsEHoXcAdbpZGL-T58ISA==/base.apk=app.morphe.android.youtube
package:/system/system_ext/app/xdivert/xdivert.apk=com.qti.xdivert
package:/my_stock/app/OppoSecurityKeyboard/OppoSecurityKeyboard.apk=com.coloros.securitykeyboard
package:/system/system_ext/priv-app/OppoLauncher/OppoLauncher.apk=com.oppo.launcher
package:/system/system_ext/priv-app/CustCoreApp/CustCoreApp.apk=com.oplus.customize.coreapp
package:/data/app/~~Cu57XfWmzE2NVXYHA5NlBA==/com.google.android.apps.bard-Uelyjelg6kFUCZnLrRp3sg==/base.apk=com.google.android.apps.bard
package:/data/app/~~FiBx5XT-bt2UZlOAm5NPPw==/com.google.android.apps.docs-jgUIYDV0ZoGT58jD91oz9A==/base.apk=com.google.android.apps.docs
package:/my_product/overlay/framework_res_overlay_ZERO_TOUCH.19672.apk=android.frameworkres.overlay.ZERO_TOUCH
package:/data/app/~~UNYsLw7vaXSIMCoMMHh7fA==/com.google.android.apps.maps-GbgWqn7GSQEly9Ov2uMzOQ==/base.apk=com.google.android.apps.maps
package:/system/product/app/com.google.android.modulemetadata/com.google.android.modulemetadata.apk=com.google.android.modulemetadata
package:/system/system_ext/app/wifirftest/wifirftest.apk=com.oppo.wifitest
package:/system_ext/framework/oplus-framework-res.apk=oplus
package:/system/priv-app/CellBroadcastLegacyApp/CellBroadcastLegacyApp.apk=com.android.cellbroadcastreceiver
package:/data/app/~~7M4xGFOgT8U-zghfq10wog==/com.meld.app-GW-hA34TxuIKDX0DgkLBUw==/base.apk=com.meld.app
package:/data/app/~~wAu_eb6RUXGERcVlEs1Anw==/com.google.android.webview-LezZAcbikmnvFseBWG-WXQ==/base.apk=com.google.android.webview
package:/system/product/overlay/IconShapeTeardrop/IconShapeTeardropOverlay.apk=com.android.theme.icon.teardrop
package:/my_stock/app/Wallpapers/Wallpapers.apk=com.coloros.wallpapers
package:/system/system_ext/app/SystemAppUpdateService/SystemAppUpdateService.apk=com.coloros.sau
package:/data/app/~~J4qcWWRot9uNBFguhev7nA==/com.coloros.weather2-n9B4er1on6CF-YWU9yFSRQ==/base.apk=com.coloros.weather2
package:/system/product/overlay/GoogleDocumentsUIOverlay.apk=com.google.android.overlay.modules.documentsui
package:/my_stock/app/FileEncryption/FileEncryption.apk=com.coloros.encryption
package:/system/system_ext/app/SimSettings/SimSettings.apk=com.qualcomm.qti.simsettings
package:/system/priv-app/NetworkStackGoogle/NetworkStackGoogle.apk=com.google.android.networkstack
package:/data/app/~~FehPxbkvblINm230fe9tfg==/com.google.android.contactkeys-2No2HntzPFJlCXuEpoe68A==/base.apk=com.google.android.contactkeys
package:/system/system_ext/priv-app/Telecom/Telecom.apk=com.android.server.telecom
package:/my_heytap/app/GoogleContactsSyncAdapter/GoogleContactsSyncAdapter.apk=com.google.android.syncadapters.contacts
package:/my_stock/app/ColorUIEngine/ColorUIEngine.apk=com.color.uiengine
package:/system/product/overlay/IconPackRoundedThemePicker/IconPackRoundedThemePickerOverlay.apk=com.android.theme.icon_pack.rounded.themepicker
package:/system/system_ext/app/KeyChain/KeyChain.apk=com.android.keychain
package:/system/system_ext/app/QdcmFF/QdcmFF.apk=com.qti.snapdragon.qdcm_ff
package:/vendor/overlay/WifiResTarget.apk=com.android.wifi.resources.overlay.target
package:/data/app/~~FlFLXIIgHgwG2nxPD45AIA==/com.android.chrome-ttdQwwT_U-JFzDBrj0recQ==/base.apk=com.android.chrome
package:/my_stock/app/OppoCompass2/OppoCompass2.apk=com.coloros.compass2
package:/system/product/overlay/IconPackFilledSystemUI/IconPackFilledSystemUIOverlay.apk=com.android.theme.icon_pack.filled.systemui
package:/system/priv-app/GooglePackageInstaller/GooglePackageInstaller.apk=com.google.android.packageinstaller
package:/my_stock/priv-app/OppoDCS/OppoDCS.apk=com.nearme.statistics.rom
package:/data/app/~~kPTt5lh_TfkweAl_6Q34yA==/com.google.android.gms-oKbqoH-kyGuFAX73gihxVQ==/base.apk=com.google.android.gms
package:/my_heytap/priv-app/GoogleServicesFramework/GoogleServicesFramework.apk=com.google.android.gsf
package:/my_heytap/priv-app/TagGoogle/TagGoogle.apk=com.google.android.tag
package:/data/app/~~Vk3jC_uahd26fsYLfIQUrw==/com.google.android.tts-6fpcrit0t4iWzmZ8-_2Rjw==/base.apk=com.google.android.tts
package:/apex/com.android.wifi/priv-app/ServiceWifiResources/ServiceWifiResources.apk=com.android.wifi.resources
package:/vendor/app/com.qualcomm.qti.gpudrivers.sm6150.api30/com.qualcomm.qti.gpudrivers.sm6150.api30.apk=com.qualcomm.qti.gpudrivers.sm6150.api30
package:/data/app/~~jtYxyScJqAyFpuwqgioWaQ==/app.revanced.android.gms-Dx6yOvb5aLygP0xHOG363Q==/base.apk=app.revanced.android.gms
package:/system/product/overlay/TelephonyResCommon.apk=com.android.phone.overlay.common
package:/system/product/overlay/CarrierConfigResCommon.apk=com.android.carrierconfig.overlay.common
package:/system/priv-app/CallLogBackup/CallLogBackup.apk=com.android.calllogbackup
package:/data/app/~~hoNBGz95cONyKSmvX2jpgg==/com.google.android.partnersetup-82lTmnzEfR7xmtEPH4uNEg==/base.apk=com.google.android.partnersetup
package:/system/product/overlay/SystemUIResCommon.apk=com.android.systemui.overlay.common
package:/system/product/overlay/TelecommResCommon.apk=com.android.server.telecom.overlay.common
package:/system/priv-app/LocalTransport/LocalTransport.apk=com.android.localtransport
package:/data/app/Videos/Videos.apk=com.google.android.videos
package:/my_heytap/overlay/GmsConfigOverlayGSA/GmsConfigOverlayGSA.apk=com.google.android.overlay.gmsconfig.gsa
package:/system/app/CarrierDefaultApp/CarrierDefaultApp.apk=com.android.carrierdefaultapp
package:/system/system_ext/app/remoteSimLockAuthentication/remoteSimLockAuthentication.apk=com.qualcomm.qti.remoteSimlockAuth
package:/my_stock/priv-app/LockAssistant/LockAssistant.apk=com.coloros.lockassistant
package:/system/system_ext/app/DeviceStatisticsService/DeviceStatisticsService.apk=com.qualcomm.qti.devicestatisticsservice
package:/system/product/overlay/FontNotoSerifSource/FontNotoSerifSourceOverlay.apk=com.android.theme.font.notoserifsource
package:/system/product/overlay/IconPackFilledAndroid/IconPackFilledAndroidOverlay.apk=com.android.theme.icon_pack.filled.android
package:/system/priv-app/ProxyHandler/ProxyHandler.apk=com.android.proxyhandler
package:/system/product/overlay/DisplayCutoutEmulationWaterfall/DisplayCutoutEmulationWaterfallOverlay.apk=com.android.internal.display.cutout.emulation.waterfall
package:/system/system_ext/app/workloadclassifier/workloadclassifier.apk=com.qualcomm.qti.workloadclassifier
package:/system/product/overlay/IconPackCircularSystemUI/IconPackCircularSystemUIOverlay.apk=com.android.theme.icon_pack.circular.systemui
package:/my_region/priv-app/SceneService/SceneService.apk=com.coloros.sceneservice
package:/my_stock/app/Calculator2/Calculator2.apk=com.coloros.calculator
package:/system/product/overlay/GooglePermissionControllerFrameworkOverlay.apk=com.google.android.overlay.modules.permissioncontroller.forframework
package:/my_heytap/priv-app/GoogleFeedback/GoogleFeedback.apk=com.google.android.feedback
package:/my_heytap/app/GooglePrintRecommendationService/GooglePrintRecommendationService.apk=com.google.android.printservice.recommendation
package:/data/app/~~lMoCk9suZMYpvCthIh_2VA==/com.google.android.calendar-rFX-bq7X0uWNEQSF6OIpQQ==/base.apk=com.google.android.calendar
package:/system/priv-app/ManagedProvisioning/ManagedProvisioning.apk=com.android.managedprovisioning
package:/system/system_ext/app/NetworkHealthService/NetworkHealthService.apk=com.oppo.nhs
package:/system/system_ext/app/OTA/OTA.apk=com.oppo.ota
package:/my_stock/priv-app/SOSHelper/SOSHelper.apk=com.oppo.sos
package:/system/priv-app/SoundPicker/SoundPicker.apk=com.android.soundpicker
package:/data/app/~~NZNcVPkXYXA84502YGk-wQ==/com.ubercab-qAxsUWRhnfgQiWeLEShPEw==/base.apk=com.ubercab
package:/my_stock/app/OppoCamera/OppoCamera.apk=com.oppo.camera
package:/system/system_ext/app/SoterService/SoterService.apk=com.tencent.soter.soterserver
package:/system/system_ext/app/DataMigrate/DataMigrate.apk=com.heytap.datamigration
package:/system/priv-app/DocumentsUIGoogle/DocumentsUIGoogle.apk=com.google.android.documentsui
package:/system/product/app/com.google.mainline.telemetry/com.google.mainline.telemetry.apk=com.google.mainline.telemetry
package:/system/system_ext/app/UXDesign/UXDesign.apk=com.coloros.uxdesign
package:/my_stock/app/Clock/Clock.apk=com.coloros.alarmclock
package:/data/app/~~X5d-Pt2PbQHFJitda2nkMw==/com.simplemobiletools.gallery.pro-drXZOoXCWbfDhCuK9Fph5w==/base.apk=com.simplemobiletools.gallery.pro
package:/my_heytap/app/ChromePartnerProvider/ChromePartnerProvider.apk=com.android.providers.partnerbookmarks
package:/system/system_ext/app/WAPPushManager/WAPPushManager.apk=com.android.smspush
package:/data/app/~~tvWxUJ6eBt6QDGVeqlD7Mw==/com.dominos.bd-UDRVDEGHbqD4-SYPo2-Nug==/base.apk=com.dominos.bd
package:/data/app/~~VtnDqj9PBP6lKEfvReBlGA==/com.coloros.gamespaceui-MMwBtAbVaIpuw7x1uWOasA==/base.apk=com.coloros.gamespaceui
package:/system/system_ext/app/WallpaperChooser/WallpaperChooser.apk=com.android.wallpaper.livepicker
package:/data/app/~~JwsOvo91fvM0IchkWI4Njg==/bd.com.upay.customer-LkTmpbfm8RXtAihgRpQNMg==/base.apk=bd.com.upay.customer
package:/data/app/~~aKZy0MV78coc1Y1_pfbB8w==/com.coloros.phonemanager-i9thhib06AAyNziScK36Uw==/base.apk=com.coloros.phonemanager
package:/my_stock/app/SecurePay/SecurePay.apk=com.coloros.securepay
package:/data/app/~~vOdjQDmare8H-FLJTQy8dw==/com.monotype.android.font.kapp.custom_1714429462-2ku2xizP-QyXsvoJlTa23Q==/base.apk=com.monotype.android.font.kapp.custom_1714429462
package:/data/app/~~ZqHMDSpVj-tQdWgYUCmA9w==/com.facebook.system-mZTnIaP3FMcll1CUXgdJYA==/base.apk=com.facebook.system
package:/system/system_ext/app/SAUHelper/SAUHelper.apk=com.coloros.sauhelper
package:/system/system_ext/app/OppoEngineerNetwork/OppoEngineerNetwork.apk=com.oppo.engineermode.network
package:/my_stock/app/realmeMovieShot/realmeMovieShot.apk=com.realme.movieshot
package:/system/product/overlay/IconShapeSquircle/IconShapeSquircleOverlay.apk=com.android.theme.icon.squircle
package:/data/app/~~v9x2uNb6G1kd0nDyuqCh6A==/com.google.android.apps.translate-mber6GpZEW8bxbLCVBYxCw==/base.apk=com.google.android.apps.translate
package:/system/system_ext/app/SafeCenter/SafeCenter.apk=com.coloros.safecenter
package:/system/system_ext/priv-app/DeepThinker/DeepThinker.apk=com.coloros.deepthinker
package:/system/priv-app/NetworkPermissionConfigGoogle/NetworkPermissionConfigGoogle.apk=com.google.android.networkstack.permissionconfig
package:/data/app/~~ExJsAuhs9yBcBa1_7GjhzQ==/com.ibbl.cellfin-meNt_OtDUgHt8Pm-L5VZzw==/base.apk=com.ibbl.cellfin
package:/system/system_ext/priv-app/StorageManager/StorageManager.apk=com.android.storagemanager
package:/my_heytap/app/BookmarkProvider/BookmarkProvider.apk=com.android.bookmarkprovider
package:/system/system_ext/priv-app/Entitlement/Entitlement.apk=com.ses.entitlement.o2
package:/system/system_ext/priv-app/Settings/Settings.apk=com.android.settings
package:/vendor/app/CneApp/CneApp.apk=com.qualcomm.qti.cne
package:/system/system_ext/app/imssettings/imssettings.apk=com.qualcomm.qti.ims
package:/system/system_ext/app/uimlpaservice/uimlpaservice.apk=com.qualcomm.qti.lpa
package:/system/system_ext/app/remotesimlockservice/remotesimlockservice.apk=com.qualcomm.qti.uim
package:/my_stock/app/MCS/MCS.apk=com.heytap.mcs
package:/my_product/overlay/NetworkStackOverlay.apk=com.google.android.networkstack.overlay
package:/system/system_ext/app/OppoEngineerMode/OppoEngineerMode.apk=com.oppo.engineermode
package:/system/product/overlay/IconPackFilledLauncher/IconPackFilledLauncherOverlay.apk=com.android.theme.icon_pack.filled.launcher
package:/system/system_ext/app/OppoExServiceUI/OppoExServiceUI.apk=com.coloros.exserviceui
package:/data/app/~~SNFwFLKAc_4NYQ9hXCfZpw==/com.google.android.projection.gearhead-hR0jMkinbRdK0R_OaN3VnA==/base.apk=com.google.android.projection.gearhead
package:/my_stock/priv-app/ColorScreenshot/ColorScreenshot.apk=com.coloros.screenshot
package:/system/system_ext/app/BTtestmode/BTtestmode.apk=com.oppo.bttestmode
package:/system/system_ext/priv-app/com.qualcomm.location/com.qualcomm.location.apk=com.qualcomm.location
package:/system/system_ext/app/OppoAtlasService/OppoAtlasService.apk=com.oppo.atlas
package:/system/system_ext/app/PostmanService/PostmanService.apk=com.oplus.postmanservice
package:/data/app/~~pvJMz9JBqY7ZJfk5t9tiyg==/com.google.android.safetycore-3V7G6NTqob0KpnBIoKjWxg==/base.apk=com.google.android.safetycore
package:/apex/com.android.apex.cts.shim/app/CtsShim/CtsShim.apk=com.android.cts.ctsshim
package:/my_stock/priv-app/VideoGallery/VideoGallery.apk=com.coloros.video
package:/system/product/overlay/ModuleMetadataGoogleOverlay.apk=com.google.android.overlay.modules.modulemetadata.forframework
package:/system/product/overlay/IconPackCircularLauncher/IconPackCircularLauncherOverlay.apk=com.android.theme.icon_pack.circular.launcher
package:/data/app/~~Ha50bamYPrlmpDAnoewYoA==/com.coloros.filemanager-AQ4pFM2PK-75TNv2OTaXKg==/base.apk=com.coloros.filemanager
package:/system/system_ext/app/uimgbaservice/uimgbaservice.apk=com.qualcomm.qti.uimGbaApp
package:/system/system_ext/priv-app/VpnDialogs/VpnDialogs.apk=com.android.vpndialogs
package:/system/system_ext/app/OppoMultiApp/OppoMultiApp.apk=com.coloros.oppomultiapp
package:/system/system_ext/app/UAFClient/UAFClient.apk=com.fido.uafclient
package:/data/app/~~CAp9V73Z2jwzftfFFTk7_Q==/com.google.android.keep-lLhPTeU1f7ljpTEMYZasDg==/base.apk=com.google.android.keep
package:/my_stock/app/NewSoundRecorder/NewSoundRecorder.apk=com.coloros.soundrecorder
package:/system/system_ext/priv-app/TeleService/TeleService.apk=com.android.phone
package:/system/priv-app/Shell/Shell.apk=com.android.shell
package:/system/product/overlay/IconPackFilledThemePicker/IconPackFilledThemePickerOverlay.apk=com.android.theme.icon_pack.filled.themepicker
package:/system/app/WallpaperBackup/WallpaperBackup.apk=com.android.wallpaperbackup
package:/system/system_ext/priv-app/BlockedNumberProvider/BlockedNumberProvider.apk=com.android.providers.blockednumber
package:/my_heytap/app/EmailPartnerProvider/EmailPartnerProvider.apk=com.android.email.partnerprovider
package:/data/app/~~gL6K5x1SmDZGa03J_Bnu4w==/com.google.android.apps.work.clouddpc-NPIf5gXQzD9kEH9z-zckSw==/base.apk=com.google.android.apps.work.clouddpc
package:/system/priv-app/UserDictionaryProvider/UserDictionaryProvider.apk=com.android.providers.userdictionary
package:/my_heytap/priv-app/GlobalSearch/GlobalSearch.apk=com.oppo.quicksearchbox
package:/system/system_ext/app/HealthService/HealthService.apk=com.coloros.healthservice
package:/system/system_ext/priv-app/seccamservice/seccamservice.apk=com.qualcomm.qti.seccamservice
package:/apex/com.android.wifi/app/OsuLogin/OsuLogin.apk=com.android.hotspot2.osulogin
package:/my_heytap/app/GoogleLocationHistory/GoogleLocationHistory.apk=com.google.android.gms.location.history
package:/system/product/overlay/NavigationBarModeGestural/NavigationBarModeGesturalOverlay.apk=com.android.internal.systemui.navbar.gestural
package:/system/priv-app/FusedLocation/FusedLocation.apk=com.android.location.fused
package:/data/app/~~kU0i3May1Of-a5_6N463bQ==/com.jndapp.iconpack.minimalist-1_sce8kPzATNLQwET-9U8A==/base.apk=com.jndapp.iconpack.minimalist
package:/system/product/overlay/AccentColorOrchid/AccentColorOrchidOverlay.apk=com.android.theme.color.orchid
package:/system/system_ext/priv-app/SystemUI/SystemUI.apk=com.android.systemui
package:/data/app/~~GJ8klfaKtUPYEARhNBCE8w==/com.os.airforce-nD7H7SmHnmUVN-lYxc7dlw==/base.apk=com.os.airforce
package:/system/product/overlay/AccentColorPurple/AccentColorPurpleOverlay.apk=com.android.theme.color.purple
package:/system/app/BluetoothMidiService/BluetoothMidiService.apk=com.android.bluetoothmidiservice
package:/system/product/app/PowerOffAlarm/PowerOffAlarm.apk=com.qualcomm.qti.poweroffalarm
package:/system/system_ext/priv-app/QAS_DVC_MSP/QAS_DVC_MSP.apk=com.qti.ltebc
package:/data/app/~~wtbkvhbqqFS9vwGlLWmLcQ==/com.facebook.appmanager-meVnVHHJU72apxNWeUxhDA==/base.apk=com.facebook.appmanager
package:/my_stock/app/OppoTZUpdateEU/OppoTZUpdateEU.apk=com.oppo.tzupdate
package:/system/system_ext/app/OppoEngineerCamera/OppoEngineerCamera.apk=com.oppo.engineermode.camera
package:/my_stock/app/RomUpdate/RomUpdate.apk=com.nearme.romupdate
package:/my_stock/app/FloatAssistant/FloatAssistant.apk=com.coloros.floatassistant
package:/my_product/overlay/CarrierConfigOverlay.19672.apk=com.android.carrierconfig.overlay
package:/my_stock/app/ChildrenSpace/ChildrenSpace.apk=com.coloros.childrenspace
package:/data/app/~~k9m2rQ5IFAtoGH-mhXtL0Q==/com.xodo.pdf.reader-ka25SQIXLIJUF2uJ02Z8bg==/base.apk=com.xodo.pdf.reader
package:/system/app/Traceur/Traceur.apk=com.android.traceur
package:/data/app/~~0Qh3xTXVG-ASf7MjmmTy6w==/net.quetta.browser-UeLJH5M06ZDgp-VqCVCgUA==/base.apk=net.quetta.browser
package:/apex/com.android.cellbroadcast/priv-app/GoogleCellBroadcastApp/GoogleCellBroadcastApp.apk=com.google.android.cellbroadcastreceiver
package:/my_stock/priv-app/HeyCast/HeyCast.apk=com.heytap.cast
package:/my_stock/priv-app/OppoGallery2/OppoGallery2.apk=com.coloros.gallery3d
package:/system/system_ext/app/WigigTetheringRRO/WigigTetheringRRO.apk=com.qualcomm.qti.server.wigig.tethering.rro
package:/system/app/Bluetooth/Bluetooth.apk=com.android.bluetooth
package:/data/app/~~ixE13_Ad7DpqX19mAE2OsA==/com.konasl.nagad-1s9-lKhB3wc4hUXLOFFF-A==/base.apk=com.konasl.nagad
package:/vendor/app/TimeService/TimeService.apk=com.qualcomm.timeservice
package:/system/system_ext/app/atfwd/atfwd.apk=com.qualcomm.atfwd
package:/system/system_ext/app/embms/embms.apk=com.qualcomm.embms
package:/system/system_ext/priv-app/ContactsProvider/ContactsProvider.apk=com.android.providers.contacts
package:/system/product/overlay/IconShapeRoundedRect/IconShapeRoundedRectOverlay.apk=com.android.theme.icon.roundedrect
package:/system/product/overlay/NavigationBarModeGesturalNarrowBack/NavigationBarModeGesturalOverlayNarrowBack.apk=com.android.internal.systemui.navbar.gestural_narrow_back
package:/system/system_ext/app/SecurityPermission/SecurityPermission.apk=com.coloros.securitypermission
package:/system/product/overlay/CellBroadcastReceiverResCommon.apk=com.android.cellbroadcastreceiver.overlay.common
package:/system/product/overlay/IconPackRoundedSettings/IconPackRoundedSettingsOverlay.apk=com.android.theme.icon_pack.rounded.settings
package:/data/app/~~prBQy2oP52VTpfKquUjh1g==/com.google.android.inputmethod.latin-_FDeWaCodfpX_vDk5dzhLw==/base.apk=com.google.android.inputmethod.latin
package:/system/system_ext/app/OppoLFEHer/OppoLFEHer.apk=com.oppo.lfeh
package:/system/product/overlay/IconPackCircularAndroid/IconPackCircularAndroidOverlay.apk=com.android.theme.icon_pack.circular.android
package:/my_heytap/priv-app/GoogleRestore/GoogleRestore.apk=com.google.android.apps.restore
```

## 5. Findings and recommendations

| ID    | Priority                   | Finding                                     | Evidence / recommendation                                                                                                                                               |
| ----- | -------------------------- | ------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| P1-01 | High remediation priority  | Old security patch                          | OS and vendor patch 2021-10-05, over five years before assessment. Check official updates or migrate to a supported device. No specific CVE exploitability established. |
| P1-02 | Medium, contextual         | USB debugging and developer options enabled | ADB=1, developer options=1, USB configuration mtp,adb. Expected during testing; disable debugging and revoke test host authorizations afterward.                        |
| P1-03 | Informational / unresolved | Unknown-source installation                 | Legacy setting returns null; verify per-app Install unknown apps permissions in Settings.                                                                               |
| P1-04 | Informational              | Verified boot and bootloader                | Green, locked, verity enforcing; positive baseline indicators, not proof of absence of compromise.                                                                      |
| P1-05 | Informational              | Encryption                                  | File-based encryption true; per-user encryption; no cryptographic validation performed.                                                                                 |
| P1-06 | Informational              | Screen lock and accessibility               | Timeout 5000 ms; accessibility 0. Actual credential strength and lock behavior not verified.                                                                            |
| P1-07 | Informational              | Device management                           | User 0 running unlocked, no profile owner, device managed false, no enabled admins listed. Password quality 0 in policy cache does not prove absence of a screen lock.  |
| P1-08 | Incomplete                 | Target package inspection                   | Placeholder not found and APK path empty. Select an authorized installed package before app-specific testing.                                                           |
| P1-09 | Informational              | Third-party app inventory                   | Review provenance and update status with owner; package names alone do not establish malicious behavior.                                                                |
| P1-10 | Informational              | User whitelist warnings                     | Four missing whitelisted overlay packages reported; no errors reported in that section. Not established as vulnerabilities.                                             |

## 6. Evidence register and integrity

SHA-256 values calculated during report preparation from the supplied files, not at original acquisition. They establish a reference for these copies only.

| Evidence file                     |   Bytes | SHA-256                                                            |
| --------------------------------- | ------: | ------------------------------------------------------------------ |
| `01-device-info.txt`              |     503 | `2f3537f23205929327e279c92d2de1daa031eca93b451d4e369cb61cfa2f9d6c` |
| `02-getprop.txt`                  |   39710 | `6b263568e3d51273fea06c1396473dcd7e359ac161a1aa1e245caa6097146508` |
| `03-adb-enabled.txt`              |       2 | `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865` |
| `04-device-policy.txt`            |     727 | `d57122f1596140d75a7d0be59de321e0fd33762013b391d5e493169a2cc038cc` |
| `05-third-party-packages.txt`     |    1440 | `eae693e16c8d52aa2187ba6451ea428137bf3399117707ddfb998266471d47cc` |
| `06-all-packages-paths.txt`       |   36608 | `d0af8f0be34bde0922a0feedcdcb7705bf230ae52fbde3957d29f4ec4af48bba` |
| `07-package-dump.txt`             | 4775710 | `1f7d4ffff0872e6d65f26fe66b3e190bda99bf13752781d1cfa2e8b7d9fd235f` |
| `08-package-info.txt`             |  168592 | `54583f9a44ca9b7e8499fd358dcf5b487958b9947ce9bbe935fb0bced0c5718f` |
| `09-device-security-settings.txt` |   26432 | `d76b07bda39a12b66042274ee05ffa79d91deef0a25076f1038ee86e1ad04e85` |

## 7. Phase 1 exit gate

| Requirement                                  | Status                                      |
| -------------------------------------------- | ------------------------------------------- |
| Device identification                        | Complete                                    |
| Device/build/patch inventory                 | Complete                                    |
| Third-party and package path inventory       | Complete                                    |
| Basic security settings                      | Collected; some manual verification pending |
| Specific authorized app inventory            | Pending — placeholder failed                |
| Evidence folder and original start timestamp | Not independently verified                  |
| Written authorization and approved scope     | Not supplied                                |
| Recoverable backup                           | Not supplied                                |

**Decision: HOLD — do not proceed to active Phase 2 testing until authorization, scope and recoverable backup are confirmed.**

## 8. Limitations

No original shell history, terminal transcript, acquisition-time hashes, backup proof or signed authorization was provided. The report does not claim root status, exploitability, successful app audit or network testing. The nine evidence files remain the primary records.

---

End of Phase 1 report.

# Phase 2 — Device Attack-Surface and Configuration Review

**Mobile penetration testing report | 19 December 2026**  
**Classification:** Confidential  
**Status:** Partial evidence review complete; Phase 2 gate NOT CLEARED.

## 1. Executive summary and scope

The assessment reviewed network exposure, Android debugging settings, application permissions, AppOps and static APK metadata for CalcES. The Phase 1 baseline identifies a realme RMX1993 running Android 11 (API 30), security patch 2021-10-05, verified boot green and locked bootloader. The Phase 2 Wi-Fi target was 192.168.0.237. Written authorization, recoverable backup and network isolation were not evidenced in the Phase 1 report; no further active testing should proceed until confirmed. Other devices, public addresses, production accounts and third-party services are excluded. A public IP appeared in an earlier command-entry screenshot, but no execution or results are evidenced; it is not an approved target.

The full TCP scan found one reachable listener (8895). Static analysis confirmed backup and cleartext traffic enabled in CalcES, but no exploitation, sensitive data disclosure or confirmed security impact was demonstrated. The missing `apkanalyzer` caused four downstream searches to produce no matches; AAPT provided a successful alternative. Final signature verification and evidence closure remain unverified.

## 2. Serial command register (00–33)

There are 33 numbered assessment steps plus step 00 (start timestamp). All are included below in procedure order, not independently verified shell-history order. Files 00–11 and 15–16 contain output without command headers; their commands are reconstructed (exact flags for socket and permission inventory commands are uncertain). Files 12–14 and 17–27 explicitly record core commands. Logging wrappers are reconstructed where necessary; no folder is added. Steps 28–33 lack uploaded evidence, except the screenshot of the initial step 30 attempt. The commands below are documentation, not instructions to rerun tests before authorization.

### Command 00 — Test Start

```bash
date -Is 2>&1 | tee 00-test-start.txt
```

**Evidence:** `00-test-start.txt` — Output supplied; command reconstructed.  
**Result:** Start recorded: 2026-12-19T08:34:28-05:00.

### Command 01 — Phone Ip

```bash
adb shell ip -4 addr show wlan0 2>&1 | tee 01-phone-ip.txt
```

**Evidence:** `01-phone-ip.txt` — Output supplied; command reconstructed.  
**Result:** Wi-Fi interface up; 192.168.0.237/24, broadcast 192.168.0.255.

### Command 02 — Top 1000 Tcp Ports

```bash
nmap -Pn -sT --top-ports 1000 192.168.0.237 2>&1 | tee 02-top-1000-tcp-ports.txt
```

**Evidence:** `02-top-1000-tcp-ports.txt` — Output supplied; command reconstructed.  
**Result:** Host up; 1,000 closed TCP ports; 0.71 s.

### Command 03 — Full Tcp Port Scan

```bash
nmap -Pn -sT -p- --reason 192.168.0.237 2>&1 | tee 03-full-tcp-port-scan.txt
```

**Evidence:** `03-full-tcp-port-scan.txt` — Output supplied; command reconstructed.  
**Result:** Host up; 65,534 closed, TCP 8895 open (syn-ack); 5.05 s.

### Command 04 — Listening Sockets

```bash
adb shell ss -tuln 2>&1 | tee 04-listening-sockets.txt
```

**Evidence:** `04-listening-sockets.txt` — Output supplied; command reconstructed.  
**Result:** TCP 8895 wildcard listener and loopback TCP 42669; UDP sockets include 5353, 1900, 8080 and 5228. Permission denied and malformed state fields limit completeness and owner attribution.

### Command 05 — Adb Enabled

```bash
adb shell settings get global adb_enabled 2>&1 | tee 05-adb-enabled.txt
```

**Evidence:** `05-adb-enabled.txt` — Output supplied; command reconstructed.  
**Result:** 1: USB debugging enabled.

### Command 06 — Developer Options

```bash
adb shell settings get global development_settings_enabled 2>&1 | tee 06-developer-options.txt
```

**Evidence:** `06-developer-options.txt` — Output supplied; command reconstructed.  
**Result:** 1: developer options enabled.

### Command 07 — Ro Debuggable

```bash
adb shell getprop ro.debuggable 2>&1 | tee 07-ro-debuggable.txt
```

**Evidence:** `07-ro-debuggable.txt` — Output supplied; command reconstructed.  
**Result:** 0: system build not debuggable by this property.

### Command 08 — Ro Secure

```bash
adb shell getprop ro.secure 2>&1 | tee 08-ro-secure.txt
```

**Evidence:** `08-ro-secure.txt` — Output supplied; command reconstructed.  
**Result:** 1: secure ADB build property.

### Command 09 — Adb Tcp Port

```bash
adb shell getprop service.adb.tcp.port 2>&1 | tee 09-adb-tcp-port.txt
```

**Evidence:** `09-adb-tcp-port.txt` — Blank output.  
**Result:** Blank output; property not reported, not proof that TCP ADB is disabled.

### Command 10 — Wireless Debugging

```bash
adb shell settings get global adb_wifi_enabled 2>&1 | tee 10-wireless-debugging.txt
```

**Evidence:** `10-wireless-debugging.txt` — Output supplied; command reconstructed.  
**Result:** 0: wireless debugging setting disabled.

### Command 11 — Selinux Status

```bash
adb shell getenforce 2>&1 | tee 11-selinux-status.txt
```

**Evidence:** `11-selinux-status.txt` — Output supplied; command reconstructed.  
**Result:** Enforcing: SELinux active.

### Command 12 — Third Party Packages

```bash
{ echo '$ adb shell pm list packages -3'; adb shell pm list packages -3; } 2>&1 | tee 12-third-party-packages.txt
```

**Evidence:** `12-third-party-packages.txt` — Command and output supplied.  
**Result:** 43 third-party package entries; inventory only, not authorization to test them.

### Command 13 — Package Permissions

```bash
{ echo '$ adb shell dumpsys package advanced.scientific.calculator.calc991.plus'; adb shell dumpsys package advanced.scientific.calculator.calc991.plus; } 2>&1 | tee 13-package-permissions.txt
```

**Evidence:** `13-package-permissions.txt` — Command and output supplied.  
**Result:** CalcES version 5.0.0.571; target SDK 29; 10 requested permissions, 8 install-time grants and 2 denied storage permissions. Backup allowed. Last update 2021-10-01.

### Command 14 — Package Appops

```bash
{ echo '$ adb shell cmd appops get advanced.scientific.calculator.calc991.plus'; adb shell cmd appops get advanced.scientific.calculator.calc991.plus; } 2>&1 | tee 14-package-appops.txt
```

**Evidence:** `14-package-appops.txt` — Command and output supplied.  
**Result:** Storage ignore; legacy storage ignore; clipboard read/write allowed with historical access; broad-storage rejection recorded. No evidence of exfiltration.

### Command 15 — Permission Groups

```bash
{ echo '$ adb shell pm list permission-groups'; adb shell pm list permission-groups; } 2>&1 | tee 15-permission-groups.txt
```

**Evidence:** `15-permission-groups.txt` — Output supplied; command reconstructed.  
**Result:** 14 permission groups, device-wide inventory.

### Command 16 — Dangerous Permissions

```bash
{ echo '$ adb shell pm list permissions -g -d'; adb shell pm list permissions -g -d; } 2>&1 | tee 16-dangerous-permissions.txt
```

**Evidence:** `16-dangerous-permissions.txt` — Output supplied; command reconstructed.  
**Result:** Device-wide dangerous permission definitions, not grants to CalcES.

### Command 17 — Apk Path

```bash
{ echo '$ adb shell pm path advanced.scientific.calculator.calc991.plus'; adb shell pm path advanced.scientific.calculator.calc991.plus; } 2>&1 | tee 17-apk-path.txt
```

**Evidence:** `17-apk-path.txt` — Command and output supplied.  
**Result:** One base APK path returned.

### Command 18 — Apk Extraction

```bash
{ echo 'adb shell pm path advanced.scientific.calculator.calc991.plus'; adb shell pm path advanced.scientific.calculator.calc991.plus; echo 'adb pull /data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk app.apk'; adb pull /data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk app.apk; } 2>&1 | tee 18-apk-extraction.txt
```

**Evidence:** `18-apk-extraction.txt` — Command and output supplied.  
**Result:** One file pulled, zero skipped; 25,114,703 bytes in 0.725 s.

### Command 19 — Apk Sha256

```bash
{ echo '$ sha256sum app.apk'; sha256sum app.apk; } 2>&1 | tee 19-apk-sha256.txt
```

**Evidence:** `19-apk-sha256.txt` — Command and output supplied.  
**Result:** Recorded SHA-256: ee3d91c9fc3b262f1fecb5af917144c34363982468956a67c9418e81e3b6bf16. Actual APK not supplied for independent rehash.

### Command 20 — Apk Declared Permissions

```bash
{ echo '$ aapt dump permissions app.apk'; aapt dump permissions app.apk; } 2>&1 | tee 20-apk-declared-permissions.txt
```

**Evidence:** `20-apk-declared-permissions.txt` — Command and output supplied.  
**Result:** 10 declared permissions; matches package dump.

### Command 21 — Android Manifest

```bash
{ echo '$ apkanalyzer manifest print app.apk'; apkanalyzer manifest print app.apk; } 2>&1 | tee 21-android-manifest.txt
```

**Evidence:** `21-android-manifest.txt` — Failed — missing utility.  
**Result:** Failed: apkanalyzer: command not found. No decoded XML produced.

### Command 22 — Manifest Xmltree

```bash
{ echo '$ aapt dump xmltree app.apk AndroidManifest.xml'; aapt dump xmltree app.apk AndroidManifest.xml; } 2>&1 | tee 22-manifest-xmltree.txt
```

**Evidence:** `22-manifest-xmltree.txt` — Command and output supplied.  
**Result:** Successful fallback: binary manifest tree decoded. See component and configuration review below.

### Command 23 — Apk Metadata

```bash
{ echo '$ aapt dump badging app.apk'; aapt dump badging app.apk; } 2>&1 | tee 23-apk-metadata.txt
```

**Evidence:** `23-apk-metadata.txt` — Command and output supplied.  
**Result:** CalcES label; version code 20200814; min SDK 16, target and compile SDK 29; optional org.apache.http.legacy.

### Command 24 — Application Components

```bash
{ echo '$ grep -nE '\''<(activity|activity-alias|service|receiver|provider)([[:space:]]|>)'\'' 21-android-manifest.txt'; grep -nE '<(activity|activity-alias|service|receiver|provider)([[:space:]]|>)' 21-android-manifest.txt; } 2>&1 | tee 24-application-components.txt
```

**Evidence:** `24-application-components.txt` — Command supplied; no matches.  
**Result:** No matches because input contains tool error, not XML. Component inventory recovered from command 22.

### Command 25 — Exported Components

```bash
{ echo '$ grep -n '\''android:exported'\'' 21-android-manifest.txt'; grep -n 'android:exported' 21-android-manifest.txt; } 2>&1 | tee 25-exported-components.txt
```

**Evidence:** `25-exported-components.txt` — Command supplied; no matches.  
**Result:** No matches because input contains tool error. Exported flags recovered from command 22.

### Command 26 — Intent Filters Deep Links

```bash
{ echo '$ grep -nE '\''intent-filter|android:scheme|android:host|android:path|BROWSABLE|android.intent.action.VIEW'\'' 21-android-manifest.txt'; grep -nE 'intent-filter|android:scheme|android:host|android:path|BROWSABLE|android.intent.action.VIEW' 21-android-manifest.txt; } 2>&1 | tee 26-intent-filters-deep-links.txt
```

**Evidence:** `26-intent-filters-deep-links.txt` — Command supplied; no matches.  
**Result:** No matches because input contains tool error. Three intent filters recovered from command 22.

### Command 27 — Debug Backup Config

```bash
{ echo '$ grep -nE '\''android:debuggable|android:allowBackup|android:fullBackupContent|android:dataExtractionRules'\'' 21-android-manifest.txt'; grep -nE 'android:debuggable|android:allowBackup|android:fullBackupContent|android:dataExtractionRules' 21-android-manifest.txt; } 2>&1 | tee 27-debug-backup-config.txt
```

**Evidence:** `27-debug-backup-config.txt` — Command supplied; no matches.  
**Result:** No matches because input contains tool error. Backup settings recovered from command 22.

### Command 28 — Cleartext Network Config

```bash
{ echo '$ grep -nE '\''android:usesCleartextTraffic|android:networkSecurityConfig'\'' 21-android-manifest.txt'; grep -nE 'android:usesCleartextTraffic|android:networkSecurityConfig' 21-android-manifest.txt; } 2>&1 | tee 28-cleartext-network-config.txt
```

**Evidence:** `28-cleartext-network-config.txt` — Not supplied / unverified.  
**Result:** No evidence file supplied; execution/result unverified. Cleartext setting independently visible in command 22.

### Command 29 — Custom Permissions

```bash
{ echo '$ grep -nE '\''<permission|android:permission|android:protectionLevel|android:readPermission|android:writePermission'\'' 21-android-manifest.txt'; grep -nE '<permission|android:permission|android:protectionLevel|android:readPermission|android:writePermission' 21-android-manifest.txt; } 2>&1 | tee 29-custom-permissions.txt
```

**Evidence:** `29-custom-permissions.txt` — Not supplied / unverified.  
**Result:** No evidence file supplied; execution/result unverified. Component permission requirements visible in command 22.

### Command 30 — Apk Signature

```bash
{ echo '$ apksigner verify --verbose --print-certs app.apk'; apksigner verify --verbose --print-certs app.apk; } 2>&1 | tee 30-apk-signature.txt
```

**Evidence:** `30-apk-signature.txt` — Attempt evidenced by screenshot; final result missing.  
**Result:** Screenshot shows command attempted, tool missing, installation accepted. Final installation and signature verification not evidenced.

### Command 31 — Test End

```bash
{ echo '$ date -Is'; date -Is; } 2>&1 | tee 31-test-end.txt
```

**Evidence:** `31-test-end.txt` — Not supplied / unverified.  
**Result:** No evidence file supplied; completion time unknown.

### Command 32 — Evidence Inventory

```bash
{ echo '$ ls -1 {00..31}-*.txt app.apk'; ls -1 {00..31}-*.txt app.apk; } 2>&1 | tee 32-evidence-inventory.txt
```

**Evidence:** `32-evidence-inventory.txt` — Not supplied / unverified.  
**Result:** No evidence file supplied; original evidence inventory unverified.

### Command 33 — Evidence Sha256

```bash
{ echo '$ sha256sum {00..32}-*.txt app.apk'; sha256sum {00..32}-*.txt app.apk; } 2>&1 | tee 33-evidence-sha256.txt
```

**Evidence:** `33-evidence-sha256.txt` — Not supplied / unverified.  
**Result:** No evidence file supplied; original final hashes unverified.

### Additional observed and suggested commands

The screenshot shows Kali offering `sudo apt install apksigner` and the user accepting installation. Completion is not established. The following were suggested afterward, but no execution evidence was supplied:

```bash
apksigner version
cp 30-apk-signature.txt 30-apk-signature-initial.txt
{ echo '$ apksigner verify --verbose --print-certs app.apk'; apksigner verify --verbose --print-certs app.apk; } 2>&1 | tee 30-apk-signature.txt
```

## 3. Static manifest and component analysis

Source: `22-manifest-xmltree.txt`. AAPT boolean `0xffffffff` means true; `0x0` means false. The manifest contains 40 components: 26 activities, 6 services, 3 receivers and 5 providers. Two explicitly exported components are permission-protected; 14 explicitly non-exported; 24 omit the attribute. For target SDK 29, activities/services/receivers with intent filters generally default to exported, and those without filters default to non-exported. Thus the inferred effective inventory is four exported and 36 non-exported, subject to platform verification.

| Exported component               | Basis                         | Protection                                                           |
| -------------------------------- | ----------------------------- | -------------------------------------------------------------------- |
| Main calculator activity         | Implicit MAIN/LAUNCHER filter | No component permission shown; expected launcher                     |
| Quick Settings tile service      | Implicit QS_TILE filter       | android.permission.BIND_QUICK_SETTINGS_TILE                          |
| Firebase FederatedSignInActivity | Explicit true                 | com.google.firebase.auth.api.gms.permission.LAUNCH_FEDERATED_SIGN_IN |
| FirebaseInstanceIdReceiver       | Explicit true                 | com.google.android.c2dm.permission.SEND                              |

All five providers explicitly non-exported. FileProvider permits URI grants; its paths resource was not decoded. No BROWSABLE or VIEW deep-link filter is present in the supplied tree. No explicit application debuggable attribute is present; default false, not a runtime test. No networkSecurityConfig or dataExtractionRules attribute is shown. Backup and fullBackupContent are true; usesCleartextTraffic is true. No custom permission declaration appears in this manifest; component permission requirements are not equivalent to custom declarations.

## 4. Findings and recommendations

| ID    | Observation                                    | Preliminary priority | Evidence        | Recommendation                                                                |
| ----- | ---------------------------------------------- | -------------------- | --------------- | ----------------------------------------------------------------------------- |
| P2-01 | Reachable unknown TCP 8895                     | Medium review        | 03, 04          | Identify owner and necessity; disable if unnecessary. No exploit established. |
| P2-02 | Old OS patch and app installation              | Medium review        | Phase 1, 13, 23 | Check supported updates; replace unsupported software. No CVE verified.       |
| P2-03 | Cleartext traffic allowed                      | Medium potential     | 22              | Require HTTPS where feasible; verify actual traffic only in authorized test.  |
| P2-04 | Backup enabled                                 | Low potential        | 13, 22          | Review backup rules and sensitive data handling.                              |
| P2-05 | USB debugging and developer options enabled    | Low temporary        | 05, 06          | Disable and revoke authorizations after testing.                              |
| P2-06 | Historical clipboard access and network grants | Informational        | 13, 14, 20, 22  | Review feature necessity; no unauthorized access demonstrated.                |
| P2-07 | Exported components                            | Informational        | 22              | Verify permission enforcement and input validation in authorized scope.       |
| P2-08 | Incomplete socket visibility                   | Limitation           | 04              | Do not infer owner or UDP reachability.                                       |
| P2-09 | Missing analyzer and final evidence            | Limitation           | 21, 24–33       | Use validated fallback and preserve final logs.                               |

Positive controls: SELinux enforcing, secure build property, non-debuggable system property, wireless debugging setting disabled, storage permissions denied, and all five providers explicitly non-exported. These do not prove absence of vulnerabilities.

## 5. Evidence preservation and gate

28 of 34 numbered TXT files are available (00–27). Six are missing (28–33). No actual APK supplied; recorded APK hash and signature scheme are not independently verified. The following SHA-256 inventory was calculated from the uploaded Phase 2 files during report preparation; it is not the original Command 33 output.

| Evidence file                    | Bytes | SHA-256                                                            |
| -------------------------------- | ----: | ------------------------------------------------------------------ |
| 00-test-start.txt                |    26 | `30bdf1af1fa3588eac744bf1f89a350ae5c157e41ffac70219f1f1e9b655af7f` |
| 01-phone-ip.txt                  |   206 | `bc9ad5a338f04a55bd2098a56ec00fa9e9e93e8fc1456823d8d8ffeba0232aae` |
| 02-top-1000-tcp-ports.txt        |   418 | `cbe82e17093ac50ddc703c63b209eecf32f009e3dfd7c3c67b486ad105f1930d` |
| 03-full-tcp-port-scan.txt        |   322 | `7ee1e9e5b185d273c3e929b3cfa57726ae09447d4739fee39adca510352725ab` |
| 04-listening-sockets.txt         |  4559 | `1f2e9b25de8a56777dd4c43922023bca23626a09c7293893d45724b41f0116fc` |
| 05-adb-enabled.txt               |     2 | `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865` |
| 06-developer-options.txt         |     2 | `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865` |
| 07-ro-debuggable.txt             |     2 | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |
| 08-ro-secure.txt                 |     2 | `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865` |
| 09-adb-tcp-port.txt              |     1 | `01ba4719c80b6fe911b091a7c05124b64eeece964e09c058ef8f9805daca546b` |
| 10-wireless-debugging.txt        |     2 | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |
| 11-selinux-status.txt            |    10 | `4fefafd0dcddf54b31a0fef448083e7b77576d86a9ec97c14bfd92479c404290` |
| 12-third-party-packages.txt      |  1472 | `f695e0d0ad77799ca7ae214202bf4a75068feabe91e54ffade9c463b1891ff6d` |
| 13-package-permissions.txt       | 12846 | `5f35011401645451ebec17144fa00aff75b3adb4cb03f1e99654dbdbd9d74e87` |
| 14-package-appops.txt            |   577 | `9bf2bcc5b4d3196ba3811b878517de7a55bf685736623cbf87e92d2bfecabcc8` |
| 15-permission-groups.txt         |   751 | `9347df8de4e39d68e8620b14620ca14e0c25ca99a968eb407f46c3cf5e9e173c` |
| 16-dangerous-permissions.txt     |  3350 | `c6ad5174010d8409fc83b9b0eada0a3bf7a743ea179deac4dee57f8b345cbfcc` |
| 17-apk-path.txt                  |   187 | `fee69d9823ce7902d6695563d3c0b4d650954274046ee1c343da6f054ed4a44d` |
| 18-apk-extraction.txt            |   377 | `8c64df33f6ab66da84d802adab33659aa7221e310c83ac75f4fe5988d5c96e67` |
| 19-apk-sha256.txt                |    94 | `c9b5fbdbf0e2bf5ec993c5cfc4f7c7ea862558f376eed59e8e402e91165ebca8` |
| 20-apk-declared-permissions.txt  |   723 | `64e4d109c403c15dc902f95d2f2414a2a820721a6ae9202c94cb4e8f34c60002` |
| 21-android-manifest.txt          |    68 | `d58b41939ad0feca5ed2c040118d31de624b48bf4f8989a4f7ef393baf2adb98` |
| 22-manifest-xmltree.txt          | 22844 | `b6c1b73d715ba69d345fa1dd52aafbc17174a74e787c141ed4441b8a9b894a06` |
| 23-apk-metadata.txt              |  5407 | `d27df9e6cf721bdb8ce372f1c87e87135fc3f18c367f2f82fd046be325fdff5e` |
| 24-application-components.txt    |   105 | `a7635ad9cc056647c650cf9b16dd68387a11955e221e54c694eb4c5f60d30df8` |
| 25-exported-components.txt       |    53 | `9f2480db9fdcf695ab371ce034892cbc4b4c33c1e2da97da700431b5abc32c06` |
| 26-intent-filters-deep-links.txt |   129 | `9429228512cbacf9136adc2c17fd1d904d1a1788891fe3f13df43e3dec9b5808` |
| 27-debug-backup-config.txt       |   130 | `796c676394bf3783902eef5f931b56e1a60e97803546e9a3c6785de0cc41bcce` |

**Gate decision:** NOT CLEARED. Confirm authorization and backup, resolve port ownership, preserve missing logs and signature results, and distinguish potential configuration risks from demonstrated security impact. No exploitation was performed or evidenced.

## Appendix A — Original evidence outputs

The supplied logs are reproduced below for traceability. Non-printable control characters in socket output are escaped for readability; hashes above refer to original bytes.

### 00-test-start.txt

```text
2026-12-19T08:34:28-05:00
```

### 01-phone-ip.txt

```text
32: wlan0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1460 qdisc mq state UP group default qlen 3000
    inet 192.168.0.237/24 brd 192.168.0.255 scope global wlan0
       valid_lft forever preferred_lft forever
```

### 02-top-1000-tcp-ports.txt

```text
Starting Nmap 7.993 ( https://nmap.org ) at 2026-12-19 08:37 -0500
Stats: 0:00:00 elapsed; 0 hosts completed (1 up), 1 undergoing Connect Scan
Connect Scan Timing: About 0.99% done
Nmap scan report for 192.168.0.237
Host is up (0.0081s latency).
All 1000 scanned ports on 192.168.0.237 are in ignored states.
Not shown: 1000 closed tcp ports (conn-refused)

Nmap done: 1 IP address (1 host up) scanned in 0.71 seconds
```

### 03-full-tcp-port-scan.txt

```text
Starting Nmap 7.993 ( https://nmap.org ) at 2026-12-19 08:38 -0500
Nmap scan report for 192.168.0.237
Host is up, received user-set (0.0076s latency).
Not shown: 65534 closed tcp ports (conn-refused)
PORT     STATE SERVICE REASON
8895/tcp open  unknown syn-ack

Nmap done: 1 IP address (1 host up) scanned in 5.05 seconds
```

### 04-listening-sockets.txt

```text
Netid  State      Recv-Q Send-Q Local Address:Port               Peer Address:Port
Cannot open netlink socket: Permission denied
Cannot open netlink socket: Permission denied
udp    UNCONN     0      0      0.0.0.0:46149              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:42080              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:5353               0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:46335              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:38874              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:47187              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:43405              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:44061              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:40024              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:48642              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:40497              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:40511              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:48734              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:44658              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0      0.0.0.0:44759              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:8080               0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:37495              0.0.0.0:*
udp    UNCONN     0      0      0.0.0.0:37540              0.0.0.0:*
udp    �C\x01��{\x01��\x13 0      0         *:41838                 *:*
udp    �C\x01��{\x01��\x13 0      0         *:41962                 *:*
udp    �C\x01��{\x01��\x13 0      0         *:42009                 *:*
udp    UNCONN     0      0         *:5228                  *:*
udp    UNCONN     0      0         *:5353                  *:*
udp    UNCONN     0      0         *:5353                  *:*
udp    �C\x01��{\x01��\x13 0      0         *:42590                 *:*
udp    UNCONN     0      0         *:1900                  *:*
udp    �C\x01��{\x01��\x13 0      0         *:42982                 *:*
udp    UNCONN     0      0        [::ffff:192.168.0.237]:39148                 *:*
udp    �C\x01��{\x01��\x13 0      0         *:44044                 *:*
udp    UNCONN     0      0         *:40043                 *:*
udp    �C\x01��{\x01��\x13 0      0         *:44177                 *:*
udp    �C\x01��{\x01��\x13 0      0         *:41552                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:42481              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:43540              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:41120              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:42309              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:43782              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:44199              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:40524              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318    0.0.0.0:43246              0.0.0.0:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:42768                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:40696                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:44798                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:43071                 *:*
tcp    LISTEN     0      0         *:8895                  *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:43620                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:40682                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:44106                 *:*
tcp    �{���_\x01��W\x02��O\x03��\x03 0      318       *:42475                 *:*
tcp    LISTEN     0      0        [::ffff:127.0.0.1]:42669                 *:*
```

### 05-adb-enabled.txt

```text
1
```

### 06-developer-options.txt

```text
1
```

### 07-ro-debuggable.txt

```text
0
```

### 08-ro-secure.txt

```text
1
```

### 09-adb-tcp-port.txt

```text

```

### 10-wireless-debugging.txt

```text
0
```

### 11-selinux-status.txt

```text
Enforcing
```

### 12-third-party-packages.txt

```text
$ adb shell pm list packages -3
package:com.pathao.user
package:com.revanced.net.revancedmanager
package:com.bKash.customerapp
package:org.telegram.messenger
package:com.mgoogle.android.gms
package:video.player.videoplayer
package:photo.editor.photoeditor.photoeditorpro
package:com.media365ltd.doctime
package:com.whatsapp
package:com.google.android.apps.authenticator2
package:com.global.foodpanda.android
package:com.gamma.scan
package:com.google.android.verifier
package:ch.deletescape.lawnchair.plah
package:com.tencent.ig
package:com.instagram.android
package:com.daraz.android
package:advanced.scientific.calculator.calc991.plus
package:com.snaptube.premium
package:com.instagram.barcelona
package:com.google.android.apps.nbu.files
package:app.morphe.android.youtube
package:com.google.android.apps.bard
package:com.google.android.apps.docs
package:com.meld.app
package:com.google.android.contactkeys
package:app.revanced.android.gms
package:com.google.android.videos
package:com.ubercab
package:com.simplemobiletools.gallery.pro
package:com.dominos.bd
package:com.coloros.gamespaceui
package:bd.com.upay.customer
package:com.monotype.android.font.kapp.custom_1714429462
package:com.google.android.apps.translate
package:com.ibbl.cellfin
package:com.google.android.safetycore
package:com.google.android.apps.work.clouddpc
package:com.jndapp.iconpack.minimalist
package:com.os.airforce
package:com.xodo.pdf.reader
package:net.quetta.browser
package:com.konasl.nagad
```

### 13-package-permissions.txt

```text
$ adb shell dumpsys package advanced.scientific.calculator.calc991.plus
Activity Resolver Table:
  Non-Data Actions:
      android.intent.action.MAIN:
        72a4bf2 advanced.scientific.calculator.calc991.plus/.main.ytivitcArotaluclaCecneicS_kLCneODahnPWsyfdoUSygLOxHQLt_e filter f524243
          Action: "android.intent.action.MAIN"
          Category: "android.intent.category.LAUNCHER"

Receiver Resolver Table:
  Non-Data Actions:
      com.google.android.c2dm.intent.RECEIVE:
        908d0c0 advanced.scientific.calculator.calc991.plus/com.google.firebase.iid.FirebaseInstanceIdReceiver filter cdb91f9
          Action: "com.google.android.c2dm.intent.RECEIVE"

Service Resolver Table:
  Non-Data Actions:
      android.service.quicksettings.action.QS_TILE:
        f8d353e advanced.scientific.calculator.calc991.plus/.tile.class_IbfqIznfZl_DXCZdrjcFXYnPL_xsFR filter 14cbf9f permission android.permission.BIND_QUICK_SETTINGS_TILE
          Action: "android.service.quicksettings.action.QS_TILE"

Registered ContentProviders:
  advanced.scientific.calculator.calc991.plus/ru.noties.jlatexmath.JLatexMathInitProvider:
    Provider{b248d4c advanced.scientific.calculator.calc991.plus/ru.noties.jlatexmath.JLatexMathInitProvider}
  advanced.scientific.calculator.calc991.plus/com.google.android.gms.ads.MobileAdsInitProvider:
    Provider{e3ef576 advanced.scientific.calculator.calc991.plus/com.google.android.gms.ads.MobileAdsInitProvider}
  advanced.scientific.calculator.calc991.plus/androidx.core.content.FileProvider:
    Provider{82b0e6f advanced.scientific.calculator.calc991.plus/androidx.core.content.FileProvider}
  advanced.scientific.calculator.calc991.plus/com.squareup.picasso.PicassoProvider:
    Provider{de9f340 advanced.scientific.calculator.calc991.plus/com.squareup.picasso.PicassoProvider}
  advanced.scientific.calculator.calc991.plus/com.google.firebase.provider.FirebaseInitProvider:
    Provider{1a0e57a advanced.scientific.calculator.calc991.plus/com.google.firebase.provider.FirebaseInitProvider}

ContentProvider Authorities:
  [advanced.scientific.calculator.calc991.plus.com.squareup.picasso]:
    Provider{de9f340 advanced.scientific.calculator.calc991.plus/com.squareup.picasso.PicassoProvider}
      applicationInfo=ApplicationInfo{d7ce06f advanced.scientific.calculator.calc991.plus}
  [advanced.scientific.calculator.calc991.plus.jlatexmathinitprovider]:
    Provider{b248d4c advanced.scientific.calculator.calc991.plus/ru.noties.jlatexmath.JLatexMathInitProvider}
      applicationInfo=ApplicationInfo{f67917c advanced.scientific.calculator.calc991.plus}
  [advanced.scientific.calculator.calc991.plus.mobileadsinitprovider]:
    Provider{e3ef576 advanced.scientific.calculator.calc991.plus/com.google.android.gms.ads.MobileAdsInitProvider}
      applicationInfo=ApplicationInfo{f54ea05 advanced.scientific.calculator.calc991.plus}
  [advanced.scientific.calculator.calc991.plus.firebaseinitprovider]:
    Provider{1a0e57a advanced.scientific.calculator.calc991.plus/com.google.firebase.provider.FirebaseInitProvider}
      applicationInfo=ApplicationInfo{b535a5a advanced.scientific.calculator.calc991.plus}
  [advanced.scientific.calculator.calc991.plus.fileprovider]:
    Provider{82b0e6f advanced.scientific.calculator.calc991.plus/androidx.core.content.FileProvider}
      applicationInfo=ApplicationInfo{3a1148b advanced.scientific.calculator.calc991.plus}

Key Set Manager:
  [advanced.scientific.calculator.calc991.plus]
      Signing KeySets: 34

Packages:
  Package [advanced.scientific.calculator.calc991.plus] (bda94f8):
    userId=10285
    pkg=Package{5452dd1 advanced.scientific.calculator.calc991.plus}
    codePath=/data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==
    resourcePath=/data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==
    legacyNativeLibraryDir=/data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/lib
    primaryCpuAbi=null
    secondaryCpuAbi=null
    versionCode=20200814 minSdk=16 targetSdk=29
    versionName=5.0.0.571
    splits=[base]
    apkSigningVersion=2
    applicationInfo=ApplicationInfo{5452dd1 advanced.scientific.calculator.calc991.plus}
    flags=[ HAS_CODE ALLOW_CLEAR_USER_DATA ALLOW_BACKUP LARGE_HEAP ]
    privateFlags=[ PRIVATE_FLAG_ACTIVITIES_RESIZE_MODE_RESIZEABLE ALLOW_AUDIO_PLAYBACK_CAPTURE PARTIALLY_DIRECT_BOOT_AWARE PRIVATE_FLAG_ALLOW_NATIVE_HEAP_POINTER_TAGGING ]
    forceQueryable=false
    queriesPackages=[]
    dataDir=/data/user/0/advanced.scientific.calculator.calc991.plus
    supportsScreens=[small, medium, large, xlarge, resizeable, anyDensity]
    usesLibraries:
      android.test.base
    usesOptionalLibraries:
      org.apache.http.legacy
    usesLibraryFiles:
      /system/framework/android.test.base.jar
      /system/framework/org.apache.http.legacy.jar
    timeStamp=2021-10-01 11:02:52
    firstInstallTime=2021-10-01 11:02:54
    lastUpdateTime=2021-10-01 11:02:54
    signatures=PackageSignatures{3106036 version:2, signatures:[d7f1f224], past signatures:[]}
    installPermissionsFixed=true
    pkgFlags=[ HAS_CODE ALLOW_CLEAR_USER_DATA ALLOW_BACKUP LARGE_HEAP ]
    requested permissions:
      android.permission.WRITE_EXTERNAL_STORAGE: restricted=true
      android.permission.READ_EXTERNAL_STORAGE: restricted=true
      android.permission.VIBRATE
      android.permission.INTERNET
      android.permission.ACCESS_NETWORK_STATE
      android.permission.WAKE_LOCK
      com.android.launcher.permission.INSTALL_SHORTCUT
      com.android.vending.BILLING
      com.google.android.c2dm.permission.RECEIVE
      com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE
    install permissions:
      com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE: granted=true
      com.google.android.c2dm.permission.RECEIVE: granted=true
      android.permission.INTERNET: granted=true
      com.android.vending.BILLING: granted=true
      android.permission.ACCESS_NETWORK_STATE: granted=true
      android.permission.VIBRATE: granted=true
      com.android.launcher.permission.INSTALL_SHORTCUT: granted=true
      android.permission.WAKE_LOCK: granted=true
    User 0: ceDataInode=5114217 installed=true hidden=false suspended=false distractionFlags=0 stopped=false notLaunched=false enabled=0 ofs=0 instant=false virtual=false
    overlay paths:
      /my_heytap/overlay/GmsConfigOverlayCommon/GmsConfigOverlayCommon.apk
      /my_heytap/overlay/GmsConfigOverlayComms/GmsConfigOverlayComms.apk
      /my_heytap/overlay/GmsConfigOverlayGSA/GmsConfigOverlayGSA.apk
      /system/product/overlay/GoogleExtServicesConfigOverlay.apk
      /system/product/overlay/GooglePermissionControllerFrameworkOverlay.apk
      /system/product/overlay/ModuleMetadataGoogleOverlay.apk
      /system/product/overlay/FrameworksResCommon.apk
      /system/product/overlay/FrameworksResCommonQva.apk
      /my_product/overlay/android_framework_res_overlay.display.product.19672.apk
      /vendor/overlay/FrameworksResTarget.apk
      /my_product/overlay/framework_res_overlay_ZERO_TOUCH.19672.apk
      gids=[3003]
      runtime permissions:
        android.permission.READ_EXTERNAL_STORAGE: granted=false, flags=[ USER_SENSITIVE_WHEN_GRANTED|USER_SENSITIVE_WHEN_DENIED|RESTRICTION_INSTALLER_EXEMPT|RESTRICTION_UPGRADE_EXEMPT]
        android.permission.WRITE_EXTERNAL_STORAGE: granted=false, flags=[ USER_SENSITIVE_WHEN_GRANTED|USER_SENSITIVE_WHEN_DENIED|RESTRICTION_INSTALLER_EXEMPT|RESTRICTION_UPGRADE_EXEMPT]

Queries:
  system apps queryable: false
  queries via package name:
  queries via intent:
    com.daraz.android:
      advanced.scientific.calculator.calc991.plus
    com.whatsapp:
      advanced.scientific.calculator.calc991.plus
    com.tencent.ig:
      advanced.scientific.calculator.calc991.plus
    video.player.videoplayer:
      advanced.scientific.calculator.calc991.plus
    com.os.airforce:
      advanced.scientific.calculator.calc991.plus
    com.instagram.android:
      advanced.scientific.calculator.calc991.plus
    com.snaptube.premium:
      advanced.scientific.calculator.calc991.plus
    app.morphe.android.youtube:
      advanced.scientific.calculator.calc991.plus
    com.jndapp.iconpack.minimalist:
      advanced.scientific.calculator.calc991.plus
  queryable via interaction:
    User 0:
      [com.android.localtransport,com.coloros.athena,com.tencent.soter.soterserver,com.coloros.securitypermission,com.oppo.engineermode.camera,com.oppo.atlas,com.android.certinstaller,com.coloros.wirelesssettings,com.oppo.engineermode.network,com.android.wallpaperbackup,com.coloros.deepthinker,com.oppo.engineermode,com.android.keychain,com.coloros.exsystemservice,com.oppo.oppopowermonitor,com.android.server.telecom,com.coloros.sau,com.coloros.oppoguardelf,com.coloros.safecenter,com.oplus.oscenter,com.android.providers.settings,android,com.oppo.multimedia.dolby,com.oppo.lfeh,com.oplus.postmanservice,com.daemon.shelper,com.coloros.simsettings,com.qti.snapdragon.qdcm_ff,com.wapi.wapicertmanage,com.android.inputdevices,com.oplus.customize.coreapp,com.oplus.crashbox,com.android.dynsystem,oplus,com.coloros.sauhelper,com.oplus.onetrace,com.coloros.healthservice,com.oppo.tzupdate,com.android.settings,com.heytap.appplatform,com.heytap.mcs,com.coloros.logkit,com.coloros.wifibackuprestore,com.coloros.notificationmanager,com.android.location.fused]:
        advanced.scientific.calculator.calc991.plus

Package Changes:
  Sequence number=17716
  User 0:
    seq=226, package=com.bKash.customerapp
    seq=2164, package=com.android.stk
    seq=3184, package=com.dubox.drive
    seq=4924, package=com.facebook.katana
    seq=5316, package=com.facebook.lite
    seq=6084, package=com.google.android.apps.authenticator2
    seq=6268, package=com.freevpnplanet
    seq=6515, package=bd.com.upay.customer
    seq=8680, package=com.konasl.nagad
    seq=11281, package=com.reddit.frontpage
    seq=11355, package=video.player.videoplayer
    seq=11716, package=com.dominos.bd
    seq=13121, package=com.ibbl.cellfin
    seq=13122, package=com.google.android.marvin.talkback
    seq=13562, package=com.daraz.android
    seq=13885, package=com.google.android.accessibility.soundamplifier
    seq=14004, package=com.google.android.apps.bard
    seq=14280, package=com.gamma.scan
    seq=15073, package=com.google.android.verifier
    seq=15140, package=com.google.ar.core
    seq=15171, package=com.pathao.user
    seq=15187, package=org.telegram.messenger
    seq=15452, package=com.facebook.system
    seq=15689, package=com.google.android.safetycore
    seq=15691, package=com.media365ltd.doctime
    seq=15814, package=com.nsave.app
    seq=15887, package=com.google.android.apps.work.clouddpc
    seq=15946, package=com.google.android.apps.wellbeing
    seq=16040, package=com.softifybd.sbnetwork
    seq=16186, package=com.xodo.pdf.reader
    seq=16538, package=com.coloros.phonemanager
    seq=16607, package=com.facebook.services
    seq=16684, package=com.tencent.ig
    seq=16737, package=net.quetta.browser
    seq=16796, package=com.instagram.barcelona
    seq=17028, package=com.google.android.apps.translate
    seq=17030, package=com.google.android.calendar
    seq=17031, package=com.google.android.inputmethod.latin
    seq=17034, package=com.ubercab
    seq=17169, package=com.google.android.apps.maps
    seq=17170, package=com.google.android.youtube
    seq=17281, package=com.surfshark.vpnclient.android
    seq=17283, package=app.revanced.android.gms
    seq=17380, package=com.google.android.googlequicksearchbox
    seq=17389, package=com.google.android.gms
    seq=17390, package=com.google.android.gm
    seq=17391, package=com.google.android.contactkeys
    seq=17587, package=com.google.android.webview
    seq=17616, package=com.google.android.keep
    seq=17619, package=com.google.android.tts
    seq=17620, package=com.google.android.apps.nbu.files
    seq=17621, package=com.android.chrome
    seq=17622, package=com.whatsapp
    seq=17623, package=com.global.foodpanda.android
    seq=17642, package=com.os.airforce
    seq=17646, package=com.instagram.android
    seq=17650, package=com.android.vending
    seq=17683, package=com.google.android.projection.gearhead
    seq=17711, package=com.google.android.apps.docs
    seq=17715, package=com.facebook.appmanager


Dexopt state:
  [advanced.scientific.calculator.calc991.plus]
    path: /data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk
      arm64: [status=speed-profile] [reason=bg-dexopt]


Compiler stats:
  [advanced.scientific.calculator.calc991.plus]
     base.apk - 11569

APEX session state:

Active APEX packages:


Inactive APEX packages:


Factory APEX packages:
```

### 14-package-appops.txt

```text
$ adb shell cmd appops get advanced.scientific.calculator.calc991.plus
Uid mode: READ_EXTERNAL_STORAGE: ignore
WRITE_EXTERNAL_STORAGE: ignore
LEGACY_STORAGE: ignore
VIBRATE: allow; time=+6d6h8m24s512ms ago; duration=+23ms
READ_CLIPBOARD: allow; time=+1736d3h8m7s104ms ago
WRITE_CLIPBOARD: allow; time=+1736d3h8m18s10ms ago
WAKE_LOCK: allow; time=+6d6h13m0s187ms ago; duration=+12ms
TOAST_WINDOW: allow; time=+1736d3h8m17s932ms ago; duration=+2s550ms
MANAGE_EXTERNAL_STORAGE: default; rejectTime=+38d16h54m0s664ms ago
NO_ISOLATED_STORAGE: deny; rejectTime=+38d16h54m0s663ms ago
```

### 15-permission-groups.txt

```text
permission group:app.revanced.android.gms.permission.CAR_INFORMATION
permission group:com.google.android.gms.permission.CAR_INFORMATION
permission group:android.permission-group.CONTACTS
permission group:android.permission-group.PHONE
permission group:android.permission-group.CALENDAR
permission group:android.permission-group.CALL_LOG
permission group:android.permission-group.CAMERA
permission group:android.permission-group.UNDEFINED
permission group:android.permission-group.ACTIVITY_RECOGNITION
permission group:android.permission-group.SENSORS
permission group:android.permission-group.LOCATION
permission group:android.permission-group.STORAGE
permission group:android.permission-group.MICROPHONE
permission group:android.permission-group.SMS
```

### 16-dangerous-permissions.txt

```text
Dangerous Permissions:

group:app.revanced.android.gms.permission.CAR_INFORMATION
  permission:app.revanced.android.gms.permission.CAR_FUEL
  permission:app.revanced.android.gms.permission.CAR_MILEAGE
  permission:app.revanced.android.gms.permission.CAR_VENDOR_EXTENSION

group:com.google.android.gms.permission.CAR_INFORMATION
  permission:com.google.android.gms.permission.CAR_VENDOR_EXTENSION
  permission:com.google.android.gms.permission.CAR_MILEAGE
  permission:com.google.android.gms.permission.CAR_FUEL

group:android.permission-group.CONTACTS

group:android.permission-group.PHONE

group:android.permission-group.CALENDAR

group:android.permission-group.CALL_LOG

group:android.permission-group.CAMERA

group:android.permission-group.UNDEFINED
  permission:android.permission.READ_SMS
  permission:android.permission.READ_CALENDAR
  permission:android.permission.READ_CALL_LOG
  permission:android.permission.ACCESS_FINE_LOCATION
  permission:android.permission.ANSWER_PHONE_CALLS
  permission:android.permission.RECEIVE_WAP_PUSH
  permission:android.permission.BODY_SENSORS
  permission:android.permission.READ_PHONE_NUMBERS
  permission:android.permission.RECEIVE_MMS
  permission:android.permission.RECEIVE_SMS
  permission:android.permission.READ_EXTERNAL_STORAGE
  permission:android.permission.ACCESS_COARSE_LOCATION
  permission:android.permission.READ_PHONE_STATE
  permission:android.permission.SEND_SMS
  permission:android.permission.CALL_PHONE
  permission:android.permission.WRITE_CONTACTS
  permission:android.permission.ACCEPT_HANDOVER
  permission:android.permission.CAMERA
  permission:android.permission.WRITE_CALENDAR
  permission:android.permission.WRITE_CALL_LOG
  permission:android.permission.USE_SIP
  permission:android.permission.PROCESS_OUTGOING_CALLS
  permission:android.permission.READ_CELL_BROADCASTS
  permission:android.permission.GET_ACCOUNTS
  permission:android.permission.WRITE_EXTERNAL_STORAGE
  permission:android.permission.ACTIVITY_RECOGNITION
  permission:android.permission.RECORD_AUDIO
  permission:android.permission.READ_CONTACTS
  permission:android.permission.ACCESS_BACKGROUND_LOCATION
  permission:android.permission.ACCESS_MEDIA_LOCATION
  permission:com.android.voicemail.permission.ADD_VOICEMAIL

group:android.permission-group.ACTIVITY_RECOGNITION

group:android.permission-group.SENSORS

group:android.permission-group.LOCATION
  permission:com.google.android.gms.permission.CAR_SPEED
  permission:app.revanced.android.gms.permission.CAR_SPEED

group:android.permission-group.STORAGE

group:android.permission-group.MICROPHONE

group:android.permission-group.SMS

ungrouped:
  permission:com.google.android.providers.talk.permission.WRITE_ONLY
  permission:app.revanced.android.googleapps.permission.GOOGLE_AUTH.local
  permission:org.codeaurora.permission.POWER_OFF_ALARM
  permission:com.google.android.gm.permission.READ_CONTENT_PROVIDER
  permission:com.qualcomm.permission.USE_EMBMS_SERVICE
  permission:app.revanced.android.googleapps.permission.GOOGLE_AUTH.writely
  permission:com.google.android.providers.talk.permission.READ_ONLY
  permission:app.revanced.android.googleapps.permission.GOOGLE_AUTH.mail
  permission:app.revanced.android.googleapps.permission.GOOGLE_AUTH.cp
  permission:app.revanced.org.microg.gms.EXTENDED_ACCESS
  permission:org.mgoogle.gms.EXTENDED_ACCESS
```

### 17-apk-path.txt

```text
$ adb shell pm path advanced.scientific.calculator.calc991.plus
package:/data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk
```

### 18-apk-extraction.txt

```text
$ adb shell pm path advanced.scientific.calculator.calc991.plus
$ adb pull /data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk app.apk
/data/app/~~njlWTRPKcUBKEguNViw_eA==/advanced.scientific.calculator.calc991.plus-YgxER54oE1bi5oQH_1NU1w==/base.apk: 1 file pulled, 0 skipped. 33.0 MB/s (25114703 bytes in 0.725s)
```

### 19-apk-sha256.txt

```text
$ sha256sum app.apk
ee3d91c9fc3b262f1fecb5af917144c34363982468956a67c9418e81e3b6bf16  app.apk
```

### 20-apk-declared-permissions.txt

```text
$ aapt dump permissions app.apk
package: advanced.scientific.calculator.calc991.plus
uses-permission: name='android.permission.WRITE_EXTERNAL_STORAGE'
uses-permission: name='android.permission.READ_EXTERNAL_STORAGE'
uses-permission: name='android.permission.VIBRATE'
uses-permission: name='android.permission.INTERNET'
uses-permission: name='android.permission.ACCESS_NETWORK_STATE'
uses-permission: name='android.permission.WAKE_LOCK'
uses-permission: name='com.android.launcher.permission.INSTALL_SHORTCUT'
uses-permission: name='com.android.vending.BILLING'
uses-permission: name='com.google.android.c2dm.permission.RECEIVE'
uses-permission: name='com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE'
```

### 21-android-manifest.txt

```text
$ apkanalyzer manifest print app.apk
apkanalyzer: command not found
```

### 22-manifest-xmltree.txt

```text
$ aapt dump xmltree app.apk AndroidManifest.xml
N: android=http://schemas.android.com/apk/res/android
  E: manifest (line=17)
    A: android:versionCode(0x0101021b)=(type 0x10)0x1343d6e
    A: android:versionName(0x0101021c)="5.0.0.571" (Raw: "5.0.0.571")
    A: android:installLocation(0x010102b7)=(type 0x10)0x0
    A: android:compileSdkVersion(0x01010572)=(type 0x10)0x1d
    A: android:compileSdkVersionCodename(0x01010573)="10" (Raw: "10")
    A: package="advanced.scientific.calculator.calc991.plus" (Raw: "advanced.scientific.calculator.calc991.plus")
    A: platformBuildVersionCode=(type 0x10)0x1d
    A: platformBuildVersionName=(type 0x10)0xa
    E: uses-sdk (line=23)
      A: android:minSdkVersion(0x0101020c)=(type 0x10)0x10
      A: android:targetSdkVersion(0x01010270)=(type 0x10)0x1d
    E: uses-permission (line=27)
      A: android:name(0x01010003)="android.permission.WRITE_EXTERNAL_STORAGE" (Raw: "android.permission.WRITE_EXTERNAL_STORAGE")
    E: uses-permission (line=28)
      A: android:name(0x01010003)="android.permission.READ_EXTERNAL_STORAGE" (Raw: "android.permission.READ_EXTERNAL_STORAGE")
    E: uses-permission (line=29)
      A: android:name(0x01010003)="android.permission.VIBRATE" (Raw: "android.permission.VIBRATE")
    E: uses-permission (line=30)
      A: android:name(0x01010003)="android.permission.INTERNET" (Raw: "android.permission.INTERNET")
    E: uses-permission (line=31)
      A: android:name(0x01010003)="android.permission.ACCESS_NETWORK_STATE" (Raw: "android.permission.ACCESS_NETWORK_STATE")
    E: uses-permission (line=32)
      A: android:name(0x01010003)="android.permission.WAKE_LOCK" (Raw: "android.permission.WAKE_LOCK")
    E: uses-permission (line=33)
      A: android:name(0x01010003)="com.android.launcher.permission.INSTALL_SHORTCUT" (Raw: "com.android.launcher.permission.INSTALL_SHORTCUT")
    E: uses-permission (line=34)
      A: android:name(0x01010003)="com.android.vending.BILLING" (Raw: "com.android.vending.BILLING")
    E: uses-permission (line=35)
      A: android:name(0x01010003)="com.google.android.c2dm.permission.RECEIVE" (Raw: "com.google.android.c2dm.permission.RECEIVE")
    E: uses-permission (line=36)
      A: android:name(0x01010003)="com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE" (Raw: "com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE")
    E: application (line=38)
      A: android:theme(0x01010000)=@0x7f12036e
      A: android:label(0x01010001)=@0x7f110bdb
      A: android:icon(0x01010002)=@0x7f0f0002
      A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.class__gqKrDFNWCcvwELVBUbXfmjTwiubPT" (Raw: "advanced.scientific.calculator.calc991.plus.class__gqKrDFNWCcvwELVBUbXfmjTwiubPT")
      A: android:allowBackup(0x01010280)=(type 0x12)0xffffffff
      A: android:largeHeap(0x0101035a)=(type 0x12)0xffffffff
      A: android:supportsRtl(0x010103af)=(type 0x12)0x0
      A: android:fullBackupContent(0x010104eb)=(type 0x12)0xffffffff
      A: android:usesCleartextTraffic(0x010104ec)=(type 0x12)0xffffffff
      A: android:resizeableActivity(0x010104f6)=(type 0x12)0xffffffff
      A: android:roundIcon(0x0101052c)=@0x7f0f0004
      A: android:appComponentFactory(0x0101057a)="androidx.core.app.CoreComponentFactory" (Raw: "androidx.core.app.CoreComponentFactory")
      E: uses-library (line=51)
        A: android:name(0x01010003)="org.apache.http.legacy" (Raw: "org.apache.http.legacy")
        A: android:required(0x0101028e)=(type 0x12)0x0
      E: meta-data (line=55)
        A: android:name(0x01010003)="com.google.android.gms.ads.APPLICATION_ID" (Raw: "com.google.android.gms.ads.APPLICATION_ID")
        A: android:value(0x01010024)="ca-app-pub-5215658812619082~4654314003" (Raw: "ca-app-pub-5215658812619082~4654314003")
      E: activity (line=59)
        A: android:label(0x01010001)=@0x7f110bdb
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.main.ytivitcArotaluclaCecneicS_kLCneODahnPWsyfdoUSygLOxHQLt_e" (Raw: "advanced.scientific.calculator.calc991.plus.main.ytivitcArotaluclaCecneicS_kLCneODahnPWsyfdoUSygLOxHQLt_e")
        A: android:launchMode(0x0101001d)=(type 0x10)0x3
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x3
        E: intent-filter (line=64)
          E: action (line=65)
            A: android:name(0x01010003)="android.intent.action.MAIN" (Raw: "android.intent.action.MAIN")
          E: category (line=67)
            A: android:name(0x01010003)="android.intent.category.LAUNCHER" (Raw: "android.intent.category.LAUNCHER")
      E: activity (line=70)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.settings.ytivitcAsgnitteS_nFvOvSNHvBUbubhFXchQyTmLLZdLUs" (Raw: "advanced.scientific.calculator.calc991.plus.settings.ytivitcAsgnitteS_nFvOvSNHvBUbubhFXchQyTmLLZdLUs")
      E: activity (line=71)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.history.ytivitcAyrotsiH_LQfHNngwLLwLCENcvxLYuewYSfvtVw" (Raw: "advanced.scientific.calculator.calc991.plus.history.ytivitcAyrotsiH_LQfHNngwLLwLCENcvxLYuewYSfvtVw")
      E: activity (line=72)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.theme.ytivitcAemehT_wHcFzxYtDLvgnVjqkfCZLBDhWvs_La" (Raw: "advanced.scientific.calculator.calc991.plus.theme.ytivitcAemehT_wHcFzxYtDLvgnVjqkfCZLBDhWvs_La")
      E: activity (line=73)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.font.ytivitcAtnoF_ccwRgYxrpveVCBDUSaLteGgzxTo_CZ" (Raw: "advanced.scientific.calculator.calc991.plus.font.ytivitcAtnoF_ccwRgYxrpveVCBDUSaLteGgzxTo_CZ")
      E: activity (line=74)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.document.ytivitcAtnemucoD_SckDPgT_qtnqCLoefVdGSHNPLYzWFY" (Raw: "advanced.scientific.calculator.calc991.plus.document.ytivitcAtnemucoD_SckDPgT_qtnqCLoefVdGSHNPLYzWFY")
      E: activity (line=75)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.premium.ytivitcAserutaeFmuimerP_eVVEDLsNg_amhAlgmZdrtxnCsNEs_L" (Raw: "advanced.scientific.calculator.calc991.plus.premium.ytivitcAserutaeFmuimerP_eVVEDLsNg_amhAlgmZdrtxnCsNEs_L")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x3
      E: activity (line=78)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.formulas.ytivitcAsalumroF_cLDt_hNDXggamANKjiGHEVDnxusvBH" (Raw: "advanced.scientific.calculator.calc991.plus.formulas.ytivitcAsalumroF_cLDt_hNDXggamANKjiGHEVDnxusvBH")
      E: activity (line=79)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.details.ytivitcAsliateDnoisserpxE_CGTBaLVlDigpPLeaVlRpWdcGKhi_UI" (Raw: "advanced.scientific.calculator.calc991.plus.details.ytivitcAsliateDnoisserpxE_CGTBaLVlDigpPLeaVlRpWdcGKhi_UI")
      E: activity (line=80)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.conversion.ytivitcAretrevnoCtinU_AwFhsBeU_CalQRlqCFCDNMEstAdDrb" (Raw: "advanced.scientific.calculator.calc991.plus.conversion.ytivitcAretrevnoCtinU_AwFhsBeU_CalQRlqCFCDNMEstAdDrb")
        A: android:launchMode(0x0101001d)=(type 0x10)0x3
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x3
      E: activity (line=85)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.conversion.ytivitcAseirogetaCnoisrevnoC_AdXiYqHrIrjLpvdGOnSUHufoRPiYbT" (Raw: "advanced.scientific.calculator.calc991.plus.conversion.ytivitcAseirogetaCnoisrevnoC_AdXiYqHrIrjLpvdGOnSUHufoRPiYbT")
      E: activity (line=94)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.conversion.ytivitcAhcraeStinUnoisrevnoC_UgcdCYFXqbDeGRYzHMNWhrETb_xcpG" (Raw: "advanced.scientific.calculator.calc991.plus.conversion.ytivitcAhcraeStinUnoisrevnoC_UgcdCYFXqbDeGRYzHMNWhrETb_xcpG")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x10
      E: activity (line=97)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.conversion.ytivitcAsetirovaFretrevnoCtinU_BIYRZpsUxSlBrEcHLZnGfsErhFnwYR" (Raw: "advanced.scientific.calculator.calc991.plus.conversion.ytivitcAsetirovaFretrevnoCtinU_BIYRZpsUxSlBrEcHLZnGfsErhFnwYR")
      E: activity (line=98)
        A: android:icon(0x01010002)=@0x7f0f0003
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.chemistry.ytivitcAyrtsimehC_roUGOoCfQjxPotTRTVelmNKAuBwCKR" (Raw: "advanced.scientific.calculator.calc991.plus.chemistry.ytivitcAyrtsimehC_roUGOoCfQjxPotTRTVelmNKAuBwCKR")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x10
      E: activity (line=102)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.programming.ytivitcAemehTrotidE_IpfKuuTCcUashVixapgkacNUpZpDwW" (Raw: "advanced.scientific.calculator.calc991.plus.programming.ytivitcAemehTrotidE_IpfKuuTCcUashVixapgkacNUpZpDwW")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x3
      E: activity (line=105)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.graph.ytivitcAhparG_XTXlmOatLMViLjsLybenGpESuHlDth" (Raw: "advanced.scientific.calculator.calc991.plus.graph.ytivitcAhparG_XTXlmOatLMViLjsLybenGpESuHlDth")
        A: android:launchMode(0x0101001d)=(type 0x10)0x1
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x3
      E: activity (line=109)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.graph.ytivitcAecapskroWhparG_glBYPChBtPWcZsenEaWGWAbKdUAyPS" (Raw: "advanced.scientific.calculator.calc991.plus.graph.ytivitcAecapskroWhparG_glBYPChBtPWcZsenEaWGWAbKdUAyPS")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x2
      E: activity (line=112)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.conversion.ytivitcAstinUllAgnitrevnoC_ZhzCBhjtvdfKynso_vtpjfWpZtNCXm" (Raw: "advanced.scientific.calculator.calc991.plus.conversion.ytivitcAstinUllAgnitrevnoC_ZhzCBhjtvdfKynso_vtpjfWpZtNCXm")
      E: activity (line=118)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.programming.class_pcQFSoNvbBHqbrMRwcdjzHoYrdNDGt" (Raw: "advanced.scientific.calculator.calc991.plus.programming.class_pcQFSoNvbBHqbrMRwcdjzHoYrdNDGt")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x10
      E: activity (line=129)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.programming.document.ytivitcAtnemucoDnwodkraM_QNkyEiAuWgEiseKQoBYPYsAoukXqOt" (Raw: "advanced.scientific.calculator.calc991.plus.programming.document.ytivitcAtnemucoDnwodkraM_QNkyEiAuWgEiseKQoBYPYsAoukXqOt")
      E: activity (line=130)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.uservariable.ytivitcAnoitcnuFresU_OGLjgwZdjIBGTwragcovmAuXCiEMts" (Raw: "advanced.scientific.calculator.calc991.plus.uservariable.ytivitcAnoitcnuFresU_OGLjgwZdjIBGTwragcovmAuXCiEMts")
      E: activity (line=131)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.uservariable.ytivitcAnoitcnuFresUgnitidE_RXERpWOjDROWVRpKQFnTyHVWuPItSi" (Raw: "advanced.scientific.calculator.calc991.plus.uservariable.ytivitcAnoitcnuFresUgnitidE_RXERpWOjDROWVRpKQFnTyHVWuPItSi")
        A: android:windowSoftInputMode(0x0101022b)=(type 0x11)0x10
      E: activity (line=134)
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.programming.ytivitcAweiVbeW_nCivtNzMWKF_WShoOlyrgSLaMG_MLf" (Raw: "advanced.scientific.calculator.calc991.plus.programming.ytivitcAweiVbeW_nCivtNzMWKF_WShoOlyrgSLaMG_MLf")
      E: provider (line=136)
        A: android:name(0x01010003)="androidx.core.content.FileProvider" (Raw: "androidx.core.content.FileProvider")
        A: android:enabled(0x0101000e)=(type 0x12)0xffffffff
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:authorities(0x01010018)="advanced.scientific.calculator.calc991.plus.fileprovider" (Raw: "advanced.scientific.calculator.calc991.plus.fileprovider")
        A: android:grantUriPermissions(0x0101001b)=(type 0x12)0xffffffff
        E: meta-data (line=142)
          A: android:name(0x01010003)="android.support.FILE_PROVIDER_PATHS" (Raw: "android.support.FILE_PROVIDER_PATHS")
          A: android:resource(0x01010025)=@0x7f140003
      E: service (line=147)
        A: android:label(0x01010001)=@0x7f110bdb
        A: android:icon(0x01010002)=@0x7f080288
        A: android:name(0x01010003)="advanced.scientific.calculator.calc991.plus.tile.class_IbfqIznfZl_DXCZdrjcFXYnPL_xsFR" (Raw: "advanced.scientific.calculator.calc991.plus.tile.class_IbfqIznfZl_DXCZdrjcFXYnPL_xsFR")
        A: android:permission(0x01010006)="android.permission.BIND_QUICK_SETTINGS_TILE" (Raw: "android.permission.BIND_QUICK_SETTINGS_TILE")
        E: intent-filter (line=152)
          E: action (line=153)
            A: android:name(0x01010003)="android.service.quicksettings.action.QS_TILE" (Raw: "android.service.quicksettings.action.QS_TILE")
      E: provider (line=157)
        A: android:name(0x01010003)="ru.noties.jlatexmath.JLatexMathInitProvider" (Raw: "ru.noties.jlatexmath.JLatexMathInitProvider")
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:authorities(0x01010018)="advanced.scientific.calculator.calc991.plus.jlatexmathinitprovider" (Raw: "advanced.scientific.calculator.calc991.plus.jlatexmathinitprovider")
      E: service (line=162)
        A: android:name(0x01010003)="com.google.firebase.components.ComponentDiscoveryService" (Raw: "com.google.firebase.components.ComponentDiscoveryService")
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:directBootAware(0x01010505)=(type 0x12)0xffffffff
        E: meta-data (line=166)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.remoteconfig.RemoteConfigRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.remoteconfig.RemoteConfigRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=169)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.storage.StorageRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.storage.StorageRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=172)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.crashlytics.CrashlyticsRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.crashlytics.CrashlyticsRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=175)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.auth.FirebaseAuthRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.auth.FirebaseAuthRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=178)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.iid.Registrar" (Raw: "com.google.firebase.components:com.google.firebase.iid.Registrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=181)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.analytics.connector.internal.AnalyticsConnectorRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.analytics.connector.internal.AnalyticsConnectorRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=184)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.abt.component.AbtRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.abt.component.AbtRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
        E: meta-data (line=187)
          A: android:name(0x01010003)="com.google.firebase.components:com.google.firebase.installations.FirebaseInstallationsRegistrar" (Raw: "com.google.firebase.components:com.google.firebase.installations.FirebaseInstallationsRegistrar")
          A: android:value(0x01010024)="com.google.firebase.components.ComponentRegistrar" (Raw: "com.google.firebase.components.ComponentRegistrar")
      E: activity (line=192)
        A: android:theme(0x01010000)=@0x01030010
        A: android:name(0x01010003)="com.google.firebase.auth.internal.FederatedSignInActivity" (Raw: "com.google.firebase.auth.internal.FederatedSignInActivity")
        A: android:permission(0x01010006)="com.google.firebase.auth.api.gms.permission.LAUNCH_FEDERATED_SIGN_IN" (Raw: "com.google.firebase.auth.api.gms.permission.LAUNCH_FEDERATED_SIGN_IN")
        A: android:exported(0x01010010)=(type 0x12)0xffffffff
        A: android:excludeFromRecents(0x01010017)=(type 0x12)0xffffffff
        A: android:launchMode(0x0101001d)=(type 0x10)0x2
      E: provider (line=200)
        A: android:name(0x01010003)="com.squareup.picasso.PicassoProvider" (Raw: "com.squareup.picasso.PicassoProvider")
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:authorities(0x01010018)="advanced.scientific.calculator.calc991.plus.com.squareup.picasso" (Raw: "advanced.scientific.calculator.calc991.plus.com.squareup.picasso")
      E: receiver (line=205)
        A: android:name(0x01010003)="com.google.firebase.iid.FirebaseInstanceIdReceiver" (Raw: "com.google.firebase.iid.FirebaseInstanceIdReceiver")
        A: android:permission(0x01010006)="com.google.android.c2dm.permission.SEND" (Raw: "com.google.android.c2dm.permission.SEND")
        A: android:exported(0x01010010)=(type 0x12)0xffffffff
        E: intent-filter (line=209)
          E: action (line=210)
            A: android:name(0x01010003)="com.google.android.c2dm.intent.RECEIVE" (Raw: "com.google.android.c2dm.intent.RECEIVE")
      E: activity (line=214)
        A: android:theme(0x01010000)=@0x01030010
        A: android:name(0x01010003)="com.google.android.gms.common.api.GoogleApiActivity" (Raw: "com.google.android.gms.common.api.GoogleApiActivity")
        A: android:exported(0x01010010)=(type 0x12)0x0
      E: receiver (line=219)
        A: android:name(0x01010003)="com.google.android.gms.measurement.AppMeasurementReceiver" (Raw: "com.google.android.gms.measurement.AppMeasurementReceiver")
        A: android:enabled(0x0101000e)=(type 0x12)0xffffffff
        A: android:exported(0x01010010)=(type 0x12)0x0
      E: service (line=225)
        A: android:name(0x01010003)="com.google.android.gms.measurement.AppMeasurementService" (Raw: "com.google.android.gms.measurement.AppMeasurementService")
        A: android:enabled(0x0101000e)=(type 0x12)0xffffffff
        A: android:exported(0x01010010)=(type 0x12)0x0
      E: service (line=229)
        A: android:name(0x01010003)="com.google.android.gms.measurement.AppMeasurementJobService" (Raw: "com.google.android.gms.measurement.AppMeasurementJobService")
        A: android:permission(0x01010006)="android.permission.BIND_JOB_SERVICE" (Raw: "android.permission.BIND_JOB_SERVICE")
        A: android:enabled(0x0101000e)=(type 0x12)0xffffffff
        A: android:exported(0x01010010)=(type 0x12)0x0
      E: activity (line=234)
        A: android:theme(0x01010000)=@0x0103000f
        A: android:name(0x01010003)="com.google.android.gms.ads.AdActivity" (Raw: "com.google.android.gms.ads.AdActivity")
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:configChanges(0x0101001f)=(type 0x11)0xfb0
      E: provider (line=240)
        A: android:name(0x01010003)="com.google.android.gms.ads.MobileAdsInitProvider" (Raw: "com.google.android.gms.ads.MobileAdsInitProvider")
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:authorities(0x01010018)="advanced.scientific.calculator.calc991.plus.mobileadsinitprovider" (Raw: "advanced.scientific.calculator.calc991.plus.mobileadsinitprovider")
        A: android:initOrder(0x0101001a)=(type 0x10)0x64
      E: provider (line=245)
        A: android:name(0x01010003)="com.google.firebase.provider.FirebaseInitProvider" (Raw: "com.google.firebase.provider.FirebaseInitProvider")
        A: android:exported(0x01010010)=(type 0x12)0x0
        A: android:authorities(0x01010018)="advanced.scientific.calculator.calc991.plus.firebaseinitprovider" (Raw: "advanced.scientific.calculator.calc991.plus.firebaseinitprovider")
        A: android:initOrder(0x0101001a)=(type 0x10)0x64
      E: meta-data (line=251)
        A: android:name(0x01010003)="com.google.android.gms.version" (Raw: "com.google.android.gms.version")
        A: android:value(0x01010024)=@0x7f0b0047
      E: service (line=255)
        A: android:name(0x01010003)="com.google.android.datatransport.runtime.backends.TransportBackendDiscovery" (Raw: "com.google.android.datatransport.runtime.backends.TransportBackendDiscovery")
        A: android:exported(0x01010010)=(type 0x12)0x0
        E: meta-data (line=258)
          A: android:name(0x01010003)="backend:com.google.android.datatransport.cct.CctBackendFactory" (Raw: "backend:com.google.android.datatransport.cct.CctBackendFactory")
          A: android:value(0x01010024)="cct" (Raw: "cct")
      E: service (line=262)
        A: android:name(0x01010003)="com.google.android.datatransport.runtime.scheduling.jobscheduling.JobInfoSchedulerService" (Raw: "com.google.android.datatransport.runtime.scheduling.jobscheduling.JobInfoSchedulerService")
        A: android:permission(0x01010006)="android.permission.BIND_JOB_SERVICE" (Raw: "android.permission.BIND_JOB_SERVICE")
        A: android:exported(0x01010010)=(type 0x12)0x0
      E: receiver (line=268)
        A: android:name(0x01010003)="com.google.android.datatransport.runtime.scheduling.jobscheduling.AlarmManagerSchedulerBroadcastReceiver" (Raw: "com.google.android.datatransport.runtime.scheduling.jobscheduling.AlarmManagerSchedulerBroadcastReceiver")
        A: android:exported(0x01010010)=(type 0x12)0x0
      E: meta-data (line=38)
        A: android:name(0x01010003)="com.android.vending.derived.apk.id" (Raw: "com.android.vending.derived.apk.id")
        A: android:value(0x01010024)=(type 0x10)0x1
```

### 23-apk-metadata.txt

```text
$ aapt dump badging app.apk
package: name='advanced.scientific.calculator.calc991.plus' versionCode='20200814' versionName='5.0.0.571' platformBuildVersionName='10' platformBuildVersionCode='29' compileSdkVersion='29' compileSdkVersionCodename='10'
install-location:'auto'
sdkVersion:'16'
targetSdkVersion:'29'
uses-permission: name='android.permission.WRITE_EXTERNAL_STORAGE'
uses-permission: name='android.permission.READ_EXTERNAL_STORAGE'
uses-permission: name='android.permission.VIBRATE'
uses-permission: name='android.permission.INTERNET'
uses-permission: name='android.permission.ACCESS_NETWORK_STATE'
uses-permission: name='android.permission.WAKE_LOCK'
uses-permission: name='com.android.launcher.permission.INSTALL_SHORTCUT'
uses-permission: name='com.android.vending.BILLING'
uses-permission: name='com.google.android.c2dm.permission.RECEIVE'
uses-permission: name='com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE'
application-label:'CalcES'
application-label-af:'CalcES'
application-label-am:'CalcES'
application-label-ar:'CalcES'
application-label-as:'CalcES'
application-label-az:'CalcES'
application-label-be:'CalcES'
application-label-bg:'CalcES'
application-label-bn:'CalcES'
application-label-bs:'CalcES'
application-label-ca:'CalcES'
application-label-cs:'CalcES'
application-label-da:'CalcES'
application-label-de:'CalcES'
application-label-el:'CalcES'
application-label-en-AU:'CalcES'
application-label-en-CA:'CalcES'
application-label-en-GB:'CalcES'
application-label-en-IN:'CalcES'
application-label-en-XC:'CalcES'
application-label-es:'CalcES'
application-label-es-US:'CalcES'
application-label-et:'CalcES'
application-label-eu:'CalcES'
application-label-fa:'CalcES'
application-label-fi:'CalcES'
application-label-fr:'CalcES'
application-label-fr-CA:'CalcES'
application-label-gl:'CalcES'
application-label-gr:'CalcES'
application-label-gu:'CalcES'
application-label-he:'CalcES'
application-label-hi:'CalcES'
application-label-hr:'CalcES'
application-label-hu:'CalcES'
application-label-hy:'CalcES'
application-label-id:'CalcES'
application-label-in:'CalcES'
application-label-is:'CalcES'
application-label-it:'CalcES'
application-label-iw:'CalcES'
application-label-ja:'CalcES'
application-label-ka:'CalcES'
application-label-kk:'CalcES'
application-label-km:'CalcES'
application-label-kn:'CalcES'
application-label-ko:'CalcES'
application-label-ky:'CalcES'
application-label-lo:'CalcES'
application-label-lt:'CalcES'
application-label-lv:'CalcES'
application-label-mk:'CalcES'
application-label-ml:'CalcES'
application-label-mn:'CalcES'
application-label-mr:'CalcES'
application-label-ms:'CalcES'
application-label-my:'CalcES'
application-label-nb:'CalcES'
application-label-ne:'CalcES'
application-label-nl:'CalcES'
application-label-or:'CalcES'
application-label-pa:'CalcES'
application-label-pl:'CalcES'
application-label-pt:'CalcES'
application-label-pt-BR:'CalcES'
application-label-pt-PT:'CalcES'
application-label-ro:'CalcES'
application-label-ru:'CalcES'
application-label-si:'CalcES'
application-label-sk:'CalcES'
application-label-sl:'CalcES'
application-label-sq:'CalcES'
application-label-sr:'CalcES'
application-label-sr-Latn:'CalcES'
application-label-sv:'CalcES'
application-label-sw:'CalcES'
application-label-ta:'CalcES'
application-label-te:'CalcES'
application-label-th:'CalcES'
application-label-tl:'CalcES'
application-label-tr:'CalcES'
application-label-ug:'CalcES'
application-label-uk:'CalcES'
application-label-ur:'CalcES'
application-label-uz:'CalcES'
application-label-vi:'CalcES'
application-label-zh:'CalcES'
application-label-zh-CH:'CalcES'
application-label-zh-CN:'CalcES'
application-label-zh-HK:'CalcES'
application-label-zh-TW:'CalcES'
application-label-zu:'CalcES'
application-icon-120:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-160:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-240:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-320:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-480:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-640:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-65534:'res/mipmap-anydpi-v26/ic_launcher.xml'
application-icon-65535:'res/mipmap-anydpi-v26/ic_launcher.xml'
application: label='CalcES' icon='res/mipmap-anydpi-v26/ic_launcher.xml'
uses-library-not-required:'org.apache.http.legacy'
launchable-activity: name='advanced.scientific.calculator.calc991.plus.main.ytivitcArotaluclaCecneicS_kLCneODahnPWsyfdoUSygLOxHQLt_e'  label='CalcES' icon=''
feature-group: label=''
  uses-feature: name='android.hardware.faketouch'
  uses-implied-feature: name='android.hardware.faketouch' reason='default feature for all apps'
main
other-activities
other-receivers
other-services
supports-screens: 'small' 'normal' 'large' 'xlarge'
supports-any-density: 'true'
locales: '--_--' 'af' 'am' 'ar' 'as' 'az' 'be' 'bg' 'bn' 'bs' 'ca' 'cs' 'da' 'de' 'el' 'en-AU' 'en-CA' 'en-GB' 'en-IN' 'en-XC' 'es' 'es-US' 'et' 'eu' 'fa' 'fi' 'fr' 'fr-CA' 'gl' 'gr' 'gu' 'he' 'hi' 'hr' 'hu' 'hy' 'id' 'in' 'is' 'it' 'iw' 'ja' 'ka' 'kk' 'km' 'kn' 'ko' 'ky' 'lo' 'lt' 'lv' 'mk' 'ml' 'mn' 'mr' 'ms' 'my' 'nb' 'ne' 'nl' 'or' 'pa' 'pl' 'pt' 'pt-BR' 'pt-PT' 'ro' 'ru' 'si' 'sk' 'sl' 'sq' 'sr' 'sr-Latn' 'sv' 'sw' 'ta' 'te' 'th' 'tl' 'tr' 'ug' 'uk' 'ur' 'uz' 'vi' 'zh' 'zh-CH' 'zh-CN' 'zh-HK' 'zh-TW' 'zu'
densities: '120' '160' '240' '320' '480' '640' '65534' '65535'
```

### 24-application-components.txt

```text
$ grep -nE '<(activity|activity-alias|service|receiver|provider)([[:space:]]|>)' 21-android-manifest.txt
```

### 25-exported-components.txt

```text
$ grep -n 'android:exported' 21-android-manifest.txt
```

### 26-intent-filters-deep-links.txt

```text
$ grep -nE 'intent-filter|android:scheme|android:host|android:path|BROWSABLE|android.intent.action.VIEW' 21-android-manifest.txt
```

### 27-debug-backup-config.txt

```text
$ grep -nE 'android:debuggable|android:allowBackup|android:fullBackupContent|android:dataExtractionRules' 21-android-manifest.txt
```

# Phase 3 — Android Application Security Assessment

**Evidence-based technical report | 19 December 2026 | Status: completed evidence collection, incomplete security coverage**

## 1. Executive summary

The assessment examined CalcES on a Realme RMX1993 (Android 11, API 30, Phase 1 baseline). APK identification, signature verification, manifest and resource decoding, runtime launch, limited log review and non-debuggable sandbox enforcement were achieved. Cleartext traffic permission and broad backup eligibility are verified configuration concerns; no exploitable vulnerability or sensitive-data compromise was demonstrated. Java source analysis failed and nine dependent tests remain blocked. This report is not a security certification.

## 2. Scope and methodology

Scope: the supplied APK and local installed calculator only, subject to explicit authorization. Device ownership alone does not establish third-party application testing permission. No production account, external endpoint exploitation, sandbox bypass, or actual data extraction is evidenced. Tools: Kali Linux, ADB, aapt, apksigner, JADX, Apktool, grep, unzip, find, SHA-256. MobSF was not evidenced. Phase 2 APK extraction is the baseline, not a new Phase 3 extraction.

- Package: `advanced.scientific.calculator.calc991.plus`
- Version: 5.0.0.571 (20200814); min SDK 16; target/compile SDK 29.
- Start/end: 2026-12-19 09:25:59–10:06:01 UTC−05:00 (40m 02s).
- APK recorded SHA-256: `ee3d91c9fc3b262f1fecb5af917144c34363982468956a67c9418e81e3b6bf16`
- Evidence: 43 numbered items, including a screenshot at 33 and an additional duplicate attachment at 38. Numbered items are not necessarily distinct executed commands.

## 3. Serial command and evidence register

Each entry preserves the recorded command, status and interpretation. Long outputs are summarized rather than reproduced wholesale; raw evidence filenames are the audit references. No command was rerun by the report author.

### 01 — Test Start

**Evidence:** `01-test-start.txt`  
**Status:** Recorded

```bash
date -Is
```

**Recorded output (including command header):**

```text
$ date -Is
2026-12-19T09:25:59-05:00
```

Start timestamp 09:25:59 UTC−05:00.

### 02 — Device Connection

**Evidence:** `02-device-connection.txt`  
**Status:** Pass

```bash
adb devices -l
```

**Recorded output (including command header):**

```text
$ adb devices -l
List of devices attached
bd0fe83c               device usb:1-2 product:RMX1993EEA model:RMX1993 device:RMX1993L1 transport_id:3
```

Authorized USB ADB connection; RMX1993, serial bd0fe83c.

### 03 — Apk Availability

**Evidence:** `03-apk-availability.txt`  
**Status:** Pass

```bash
ls -lh app.apk
```

**Recorded output (including command header):**

```text
$ ls -lh app.apk
-rw-r--r-- 1 kali kali 24M Dec 19 08:49 app.apk
```

APK present, displayed size 24M; Phase 2 extraction recorded 25,114,703 bytes.

### 04 — Apk Sha256

**Evidence:** `04-apk-sha256.txt`  
**Status:** Pass (recorded)

```bash
sha256sum app.apk
```

**Recorded output (including command header):**

```text
$ sha256sum app.apk
ee3d91c9fc3b262f1fecb5af917144c34363982468956a67c9418e81e3b6bf16  app.apk
```

SHA-256 agrees with Phase 2 and closing hash record; APK bytes not supplied.

### 05 — Apk File Type

**Evidence:** `05-apk-file-type.txt`  
**Status:** Pass

```bash
file app.apk
```

**Recorded output (including command header):**

```text
$ file app.apk
app.apk: Android package (APK), with AndroidManifest.xml
```

Android APK with AndroidManifest.xml identified.

### 06 — Apk Metadata

**Evidence:** `06-apk-metadata.txt`  
**Status:** Pass

```bash
aapt dump badging app.apk
```

CalcES 5.0.0.571, versionCode 20200814, min SDK 16, target/compile SDK 29.

### 07 — Apk Signature

**Evidence:** `07-apk-signature.txt`  
**Status:** Pass

```bash
apksigner verify --verbose --print-certs app.apk
```

**Recorded output (including command header):**

```text
$ apksigner verify --verbose --print-certs app.apk
Verifies
Verified using v1 scheme (JAR signing): true
Verified using v2 scheme (APK Signature Scheme v2): true
Verified using v3 scheme (APK Signature Scheme v3): false
Verified using v3.1 scheme (APK Signature Scheme v3.1): false
Verified using v4 scheme (APK Signature Scheme v4): false
Verified for SourceStamp: false
Number of signers: 1
Signer #1 certificate DN: EMAILADDRESS=android@android.com, CN=Android, OU=Android, O=Android, L=Mountain View, ST=California, C=US
Signer #1 certificate SHA-256 digest: a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc
Signer #1 certificate SHA-1 digest: 61ed377e85d386a8dfee6b864bd85b0bfaa5af81
Signer #1 certificate MD5 digest: e89b158e4bcf988ebd09eb83f5378e87
Signer #1 key algorithm: RSA
Signer #1 key size (bits): 2048
Signer #1 public key SHA-256 digest: ef57b690165cb561b5026922c00d2d6574e8b184fa7d161e076f06e06e6d35db
Signer #1 public key SHA-1 digest: 0c2440c055c753a8f0493b4e602d3ea0096b1023
Signer #1 public key MD5 digest: 452f8cfe026b30a8a3e99a6074e5f285
```

Signature verifies v1/v2, one RSA 2048-bit signer; v3/v3.1/v4 and SourceStamp not verified. Provenance not established.

### 08 — Apk Permissions

**Evidence:** `08-apk-permissions.txt`  
**Status:** Pass

```bash
aapt dump permissions app.apk
```

**Recorded output (including command header):**

```text
$ aapt dump permissions app.apk
package: advanced.scientific.calculator.calc991.plus
uses-permission: name='android.permission.WRITE_EXTERNAL_STORAGE'
uses-permission: name='android.permission.READ_EXTERNAL_STORAGE'
uses-permission: name='android.permission.VIBRATE'
uses-permission: name='android.permission.INTERNET'
uses-permission: name='android.permission.ACCESS_NETWORK_STATE'
uses-permission: name='android.permission.WAKE_LOCK'
uses-permission: name='com.android.launcher.permission.INSTALL_SHORTCUT'
uses-permission: name='com.android.vending.BILLING'
uses-permission: name='com.google.android.c2dm.permission.RECEIVE'
uses-permission: name='com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE'
```

Ten declared permissions; two storage permissions are dangerous, denied in Phase 2. Declaration is not a runtime grant.

### 09 — Manifest Xmltree

**Evidence:** `09-manifest-xmltree.txt`  
**Status:** Pass

```bash
aapt dump xmltree app.apk AndroidManifest.xml
```

Binary manifest decoded; corroborates application metadata and configuration.

### 10 — Jadx Version

**Evidence:** `10-jadx-version.txt`  
**Status:** Pass

```bash
jadx --version
```

**Recorded output (including command header):**

```text
$ jadx --version
1.5.7
```

JADX 1.5.7 available.

### 11 — Apktool Version

**Evidence:** `11-apktool-version.txt`  
**Status:** Pass

```bash
apktool --version
```

**Recorded output (including command header):**

```text
$ apktool --version
2.7.0-dirty
```

Apktool 2.7.0-dirty available.

### 12 — Jadx Decompilation

**Evidence:** `12-jadx-decompilation.txt`  
**Status:** Failed

```bash
jadx -d jadx-output app.apk
```

**Recorded output (including command header):**

```text
$ jadx -d jadx-output app.apk
ERROR - Incorrect arguments: File not found /usr/share/jadx/bin/app.apk
```

JADX resolved relative APK path to /usr/share/jadx/bin/app.apk, which was absent. No successful retry supplied.

### 13 — Apktool Decoding

**Evidence:** `13-apktool-decoding.txt`  
**Status:** Pass

```bash
apktool d app.apk -o apktool-output
```

**Recorded output (including command header):**

```text
$ apktool d app.apk -o apktool-output
I: Using Apktool 2.7.0-dirty on app.apk
I: Loading resource table...
I: Decoding AndroidManifest.xml with resources...
I: Loading resource table from file: /home/kali/.local/share/apktool/framework/1.apk
I: Regular manifest package...
I: Decoding file-resources...
I: Decoding values */* XMLs...
I: Baksmaling classes.dex...
I: Baksmaling classes2.dex...
I: Copying assets and libs...
I: Copying unknown files...
I: Copying original files...
```

Apktool decoded resources and both DEX files into Smali. This is not Java decompilation.

### 14 — Decoded Manifest

**Evidence:** `14-decoded-manifest.txt`  
**Status:** Pass

```bash
cat apktool-output/AndroidManifest.xml
```

Readable manifest obtained; component and configuration review possible.

### 15 — Apk File Inventory

**Evidence:** `15-apk-file-inventory.txt`  
**Status:** Pass

```bash
unzip -l app.apk
```

4,486 archive files, 42,600,231 uncompressed bytes, two DEX files.

### 16 — Configuration Files

**Evidence:** `16-configuration-files.txt`  
**Status:** Pass

```bash
find apktool-output/res/xml apktool-output/assets -type f
```

Configuration/assets inventory; jQuery 2.1.4 and HTML assets identified. Listing alone does not establish vulnerable usage.

### 17 — Backup Debug Config

**Evidence:** `17-backup-debug-config.txt`  
**Status:** Concern

```bash
grep -nE 'allowBackup|fullBackupContent|dataExtractionRules|debuggable' apktool-output/AndroidManifest.xml
```

allowBackup=true, fullBackupContent=true; debuggable absent (default false). Actual backup contents not tested.

### 18 — Network Security Config

**Evidence:** `18-network-security-config.txt`  
**Status:** Concern

```bash
grep -nE 'usesCleartextTraffic|networkSecurityConfig' apktool-output/AndroidManifest.xml
```

usesCleartextTraffic=true; no custom networkSecurityConfig declared. Actual HTTP traffic not captured.

### 19 — Exported Components

**Evidence:** `19-exported-components.txt`  
**Status:** Review

```bash
grep -nE 'android:exported|android:permission|android:grantUriPermissions' apktool-output/AndroidManifest.xml
```

Two explicitly exported components have declared permissions; launcher and tile implicit export behavior relevant. Five providers explicitly non-exported; FileProvider allows URI grants.

### 20 — Deep Link Config

**Evidence:** `20-deep-link-config.txt`  
**Status:** Pass (inventory)

```bash
grep -nE 'intent-filter|BROWSABLE|android.intent.action.VIEW|android:scheme|android:host|android:path' apktool-output/AndroidManifest.xml
```

**Recorded output (including command header):**

```text
$ grep -nE 'intent-filter|BROWSABLE|android.intent.action.VIEW|android:scheme|android:host|android:path' apktool-output/AndroidManifest.xml
16:            <intent-filter>
19:            </intent-filter>
47:            <intent-filter>
49:            </intent-filter>
65:            <intent-filter>
67:            </intent-filter>
```

Three intent filters; no VIEW/BROWSABLE or scheme/host/path declarations identified. No documented deep link.

### 21 — Sensitive Value Review

**Evidence:** `21-sensitive-value-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'api_key|apikey|password|client_secret|access_token|private_key' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'api_key|apikey|password|client_secret|access_token|private_key' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Hardcoded sensitive values search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 22 — Logging Review

**Evidence:** `22-logging-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'Log\.(d|v|i|w|e)|System\.out\.print' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'Log\.(d|v|i|w|e)|System\.out\.print' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Logging calls search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 23 — Local Storage Review

**Evidence:** `23-local-storage-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'SharedPreferences|SQLiteDatabase|openFileOutput|EncryptedSharedPreferences' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'SharedPreferences|SQLiteDatabase|openFileOutput|EncryptedSharedPreferences' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Local storage apis search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 24 — Webview Review

**Evidence:** `24-webview-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'setJavaScriptEnabled|addJavascriptInterface|setAllowFileAccess|setAllowUniversalAccessFromFileURLs|setMixedContentMode' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'setJavaScriptEnabled|addJavascriptInterface|setAllowFileAccess|setAllowUniversalAccessFromFileURLs|setMixedContentMode' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Webview settings search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 25 — Tls Review

**Evidence:** `25-tls-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'TrustManager|HostnameVerifier|SSLContext|onReceivedSslError|CertificatePinner' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'TrustManager|HostnameVerifier|SSLContext|onReceivedSslError|CertificatePinner' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Tls trust decisions search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 26 — Cryptography Review

**Evidence:** `26-cryptography-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'Cipher\.getInstance|SecretKeySpec|MessageDigest|SecureRandom|IvParameterSpec' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'Cipher\.getInstance|SecretKeySpec|MessageDigest|SecureRandom|IvParameterSpec' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Cryptographic apis search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 27 — Endpoint Review

**Evidence:** `27-endpoint-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'https?://' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'https?://' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Network endpoints search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 28 — Authentication Session Review

**Evidence:** `28-authentication-session-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'Authorization|Bearer|SessionManager|refreshToken|CookieManager|logout' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'Authorization|Bearer|SessionManager|refreshToken|CookieManager|logout' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Authentication/session apis search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 29 — Intent Input Review

**Evidence:** `29-intent-input-review.txt`  
**Status:** Blocked

```bash
grep -rilE 'getIntent\(|getData\(|getStringExtra\(|onNewIntent\(' jadx-output/sources
```

**Recorded output (including command header):**

```text
$ grep -rilE 'getIntent\(|getData\(|getStringExtra\(|onNewIntent\(' jadx-output/sources
grep: jadx-output/sources: No such file or directory
```

Intent input handling search failed because jadx-output/sources did not exist. No conclusion about presence or absence of weaknesses.

### 30 — Installed App Review

**Evidence:** `30-installed-app-review.txt`  
**Status:** Invalid target

```bash
adb shell dumpsys package com.example.app
```

Placeholder com.example.app used. Output is broad package visibility data, not a valid target review. Phase 2 targeted dump remains baseline.

### 31 — Test App Installation

**Evidence:** `31-test-app-installation.txt`  
**Status:** Failed

```bash
adb install -r app.apk
```

**Recorded output (including command header):**

```text
$ adb install -r app.apk
adb: failed to install app.apk: Performing Streamed Install
```

Streamed install failed; underlying reason unknown. Existing installed app used subsequently; no fresh install proven.

### 32 — App Launch

**Evidence:** `32-app-launch.txt`  
**Status:** Failed

```bash
adb shell monkey -p com.example.app -c android.intent.category.LAUNCHER 1
```

**Recorded output (including command header):**

```text
$ adb shell monkey -p com.example.app -c android.intent.category.LAUNCHER 1
adb: device unauthorized.
This adb server's $ADB_VENDOR_KEYS is not set
Try 'adb kill-server' if that seems wrong.
Otherwise check for a confirmation dialog on your device.
```

ADB unauthorized; placeholder package also incorrect. Later corrected launch documented in screenshot.

### 33 — App Process Identification

**Evidence:** `33-app-process-identification.webp`  
**Status:** Pass (retry)

```bash
adb shell pm path advanced.scientific.calculator.calc991.plus
adb shell monkey -p advanced.scientific.calculator.calc991.plus -c android.intent.category.LAUNCHER 1
adb shell ps -A | grep -i calculator
```

Screenshot shows package path, corrected Monkey launch (1 event, 163 ms), process PID 29729, user u0_a285, state S. Original 33-app-process-id.txt is listed but not supplied under that name.

### 34 — App Logcat

**Evidence:** `34-app-logcat.txt`  
**Status:** Invalid capture

```bash
adb logcat --pid=12345 -v time
```

**Recorded output (including command header):**

```text
$ adb logcat --pid=12345 -v time
```

Placeholder PID 12345; file contains command only. No runtime evidence.

### 35 — App Process Id

**Evidence:** `35-app-process-id.txt`  
**Status:** Pass

```bash
adb shell pidof advanced.scientific.calculator.calc991.plus
```

**Recorded output (including command header):**

```text
$ adb shell pidof advanced.scientific.calculator.calc991.plus
29729
```

Actual PID 29729 returned. Uploaded filename differs from closing inventory; compare hashes below.

### 36 — App Logcat

**Evidence:** `36-app-logcat.txt`  
**Status:** Pass (limited)

```bash
adb logcat --pid=29729 -v time
```

PID-filtered runtime log; observed timestamps 20:48:22.911–20:48:28.143 (about 5.232 seconds of logged events, not necessarily capture duration).

### 37 — Sensitive Log Review

**Evidence:** `37-sensitive-log-review.txt`  
**Status:** Pass (limited)

```bash
grep -Eic 'token|password|secret|authorization|cookie|email|phone' 36-app-logcat.txt
```

**Recorded output (including command header):**

```text
$ grep -Eic 'token|password|secret|authorization|cookie|email|phone' 36-app-logcat.txt
0
```

Zero matching lines for seven sensitive keywords; not proof of absence of sensitive data.

### 38 — Sandbox Identity

**Evidence:** `38-sandbox-identity.txt`  
**Status:** Pass (expected denial)

```bash
adb shell run-as com.example.app id
adb shell run-as advanced.scientific.calculator.calc991.plus id
adb shell run-as advanced.scientific.calculator.calc991.plus id
```

**Recorded output (including command header):**

```text
$ adb shell run-as com.example.app id
run-as: unknown package: com.example.app
$ adb shell run-as advanced.scientific.calculator.calc991.plus id
run-as: package not debuggable: advanced.scientific.calculator.calc991.plus
$ adb shell run-as advanced.scientific.calculator.calc991.plus id
run-as: package not debuggable: advanced.scientific.calculator.calc991.plus
```

Initial placeholder returned unknown package; corrected run-as rejected twice because package not debuggable. Duplicate attachment is not a separate test.

### 39 — Sandbox Directory

**Evidence:** `39-sandbox-directory.txt`  
**Status:** Skipped

```bash
adb shell run-as advanced.scientific.calculator.calc991.plus ls -la
```

**Recorded output (including command header):**

```text
$ adb shell run-as advanced.scientific.calculator.calc991.plus ls -la
SKIPPED: Application is not debuggable. Android sandbox restriction respected.
```

Directory inspection intentionally not executed after run-as denial; evidence contains planned command and skip note.

### 40 — Deep Link Test

**Evidence:** `40-deep-link-test.txt`  
**Status:** Not applicable

No shell command recorded; evidence is a status note.

**Recorded output (including command header):**

```text
Package: advanced.scientific.calculator.calc991.plus
Test: Deep-link security assessment
NOT APPLICABLE: No documented deep link identified in the reviewed manifest.
```

No documented deep link identified. No am start deep-link command executed.

### 41 — Test End

**Evidence:** `41-test-end.txt`  
**Status:** Recorded

```bash
date -Is
```

**Recorded output (including command header):**

```text
$ date -Is
2026-12-19T10:06:01-05:00
```

End 10:06:01 UTC−05:00; elapsed wall time 40 minutes 2 seconds.

### 42 — Evidence Inventory

**Evidence:** `42-evidence-inventory.txt`  
**Status:** Partial

```bash
ls -lh {01..39}-*.txt
```

Inventory glob covers prefixes 01–39 only; excludes later evidence and screenshot; multiple filenames for some numbers.

### 43 — Evidence Sha256

**Evidence:** `43-evidence-sha256.txt`  
**Status:** Partial

```bash
sha256sum {01..40}-*.txt app.apk
```

Hash glob covers prefixes 01–40 and APK; excludes 41–43 and screenshot. Recorded APK hash consistent; see independent evidence comparison.

## 4. Manifest and permissions

Component counts independently parsed from supplied decoded manifest: {'activity': 26, 'provider': 5, 'service': 6, 'receiver': 3}. Export attributes: {'implicit': 24, 'false': 14, 'true': 2}. Implicit defaults depend on component type, intent filters and platform/target SDK.

| Permission | Interpretation |
| ---------- | -------------- |

| `android.permission.WRITE_EXTERNAL_STORAGE` | Dangerous storage permission; denied in Phase 2 |

| `android.permission.READ_EXTERNAL_STORAGE` | Dangerous storage permission; denied in Phase 2 |

| `android.permission.VIBRATE` | Declared; not evidence of actual use |

| `android.permission.INTERNET` | Declared; not evidence of actual use |

| `android.permission.ACCESS_NETWORK_STATE` | Declared; not evidence of actual use |

| `android.permission.WAKE_LOCK` | Declared; not evidence of actual use |

| `com.android.launcher.permission.INSTALL_SHORTCUT` | Declared; not evidence of actual use |

| `com.android.vending.BILLING` | Declared; not evidence of actual use |

| `com.google.android.c2dm.permission.RECEIVE` | Declared; not evidence of actual use |

| `com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE` | Declared; not evidence of actual use |

## 5. Findings and risk register

Ratings are provisional qualitative assessments; no CVSS score is assigned without a validated exploit path.

| ID  | Finding | Rating / confidence | Evidence and remediation |
| --- | ------- | ------------------- | ------------------------ |

| P3-001 / 008 | Cleartext permitted; platform default network configuration | Potential medium impact; configuration confirmed | 14, 18, 36. Disable cleartext and enforce HTTPS; validate actual traffic on authorized staging. |

| P3-002 | Backup enabled | Potential low–medium impact; configuration confirmed | 14, 17. Restrict backup of sensitive data; actual backup contents untested. |

| P3-003 | Legacy target SDK | Maintenance concern | 06. Update SDK and dependencies; old target alone is not an exploit. |

| P3-004 | jQuery 2.1.4 asset | Unvalidated dependency concern | 16. Upgrade and assess reachable usage. |

| P3-005 | Exported components | Review required | 19. Firebase sign-in and messaging components declare permissions; launcher and tile implicit exports; validate input and URI grants in authorized build. |

| P3-006 | Generic Android signing identity | Provenance unverified | 07. Compare certificate to trusted publisher release; signature validity is not publisher authenticity. |

| P3-007 | Obfuscated names | Informational | 14, 16. Not evidence of malware or vulnerability. |

| P3-009 | Internal path and stack trace in logs | Informational | 36 lines 60–80. userFunction.json missing; no file contents disclosed. Reduce verbose release logging. |

| P3-010 | Firebase/advertising initialization | Privacy review | 36 lines 18–43. Crashlytics 17.1.1, Auth, measurement 31000 and Ads module observed; transmission not demonstrated. |

| P3-011 | Resource and class-loader warnings | Informational | 36 lines 48–50, 132–138. Review resource closure and dependencies; not confirmed security defect. |

## 6. Dynamic analysis and positive controls

Runtime log also reports debugger not started (line 5), default network security (13–14), private file missing (60–80), duplicate classes and resource warnings. No fatal exception or sensitive keyword match in supplied capture. The log is brief and does not cover authenticated flows, actual network packets or all application features. PID 29729 is session-specific. Android rejected run-as twice; directory inspection was skipped, not passed. No sandbox escape was attempted or established. All five providers are explicitly non-exported; permission checks and FileProvider URI scope remain unvalidated.

## 7. Evidence integrity and reconciliation

The following comparison independently hashes mounted evidence bytes against the recorded closing manifest. A matching hash establishes consistency with that manifest, not chain-of-custody authenticity.

| Uploaded evidence | Measured SHA-256 | Comparison |
| ----------------- | ---------------- | ---------- |

| `01-test-start.txt` | `2c22e89eb0aaf4def0522309cc7e7f3bd5c407753597e47b9128a8dbce82ad0e` | Match |

| `02-device-connection.txt` | `d306b7a807fc5cd2d526aba9aed8e8b4ab11e92546c704d677161d0103d9b45e` | Match |

| `03-apk-availability.txt` | `1b274360f3149c368d1f10bfa0fdae2a742ca718da6074346b7f45bf3fac4a07` | Match |

| `04-apk-sha256.txt` | `c9b5fbdbf0e2bf5ec993c5cfc4f7c7ea862558f376eed59e8e402e91165ebca8` | Match |

| `05-apk-file-type.txt` | `7561392b89f3277beea29c098faae04aa138e64d80cb771c28b54f858d69c4d0` | Match |

| `06-apk-metadata.txt` | `d27df9e6cf721bdb8ce372f1c87e87135fc3f18c367f2f82fd046be325fdff5e` | Match |

| `07-apk-signature.txt` | `20e313bca8ad9018dc4f11a1454e428f67ebc80894b2c52d487f915333239da9` | Match |

| `08-apk-permissions.txt` | `64e4d109c403c15dc902f95d2f2414a2a820721a6ae9202c94cb4e8f34c60002` | Match |

| `09-manifest-xmltree.txt` | `b6c1b73d715ba69d345fa1dd52aafbc17174a74e787c141ed4441b8a9b894a06` | Match |

| `10-jadx-version.txt` | `2cd22cbfd6b983ba28d8235af3e5a2cb2091f77257dcdf9c48c8c9fdca3dab29` | Match |

| `11-apktool-version.txt` | `2bb840127e51a72796c96398bff04ee78eb5362f7861d99456c5198959cdcdff` | Match |

| `12-jadx-decompilation.txt` | `efd57fc60fd13fbcb06381e273063b0c3d25402ba3539a9c1e645541540777b5` | Match |

| `13-apktool-decoding.txt` | `2024f443a511caf3a01c32828711672981ac96192d4a4cfafb98a4db5da9b2f5` | Match |

| `14-decoded-manifest.txt` | `c8720ce7c724986f5e2220490e5a5edefea99839e585e531ed3247f4542a2e5a` | Match |

| `15-apk-file-inventory.txt` | `93affffabb350d4ecd8f56e35edf8ce592d99f022731bebcabe5f907e3bb8a78` | Match |

| `16-configuration-files.txt` | `7abd1c7b7df0f2678f997f09037483f15f9f7d87e63c4925367653c36ed1ec24` | Match |

| `17-backup-debug-config.txt` | `722dee6223eb5a126cf5a847f977088953f478c0cc0d575c6a2adc844672fac0` | Match |

| `18-network-security-config.txt` | `92bef7bae7ffc2af3c8a883eea4afdc5365379ef3ea1379d6436b22da6031551` | Match |

| `19-exported-components.txt` | `cd511d7641c447e822b5b59781d1e6878d86d1d040f89eaf0aef947308983813` | Match |

| `20-deep-link-config.txt` | `f22cab06c233b3cfb2639b842a96d451d7b2134645d3353247c78f2d9bd704ce` | Match |

| `21-sensitive-value-review.txt` | `90832b5fd3ae028f028d04e164e42c7f8b16ee2bb970059dc41b719843fa0930` | Match |

| `22-logging-review.txt` | `f8cdd6ebb01adaf86edb8d0402b7956f83480ea8ea0701a068635c130acb9826` | Match |

| `23-local-storage-review.txt` | `af02f5fd0ed70897827e48233c97252ab6ce906918991de36ceb4be908200f47` | Match |

| `24-webview-review.txt` | `88b5451ebdde9d55c445a62809db4e1e703fff62dd86f26dcf0e5973681323d5` | Match |

| `25-tls-review.txt` | `e8a31f921513c9d1394981bf7620279f46a391961e1b3ee1d76f6653cdcfc839` | Match |

| `26-cryptography-review.txt` | `0492851d0e90165b72e9e5d333ea6be63825d345aa42418fea5e915da1a863b2` | Match |

| `27-endpoint-review.txt` | `895afcc3784a95b78983068b6a42690235b1733ca562dde0b823afb7b4fc9f67` | Match |

| `28-authentication-session-review.txt` | `0f5029d3b4bf63b6a48474236592a26e50794dd11a0071fccc785a31cdcfaf8e` | Match |

| `29-intent-input-review.txt` | `340cb10dee05cbfe28d42281c468772faee837d1522f3d7470d2bcaa8d9b9c00` | Match |

| `30-installed-app-review.txt` | `63da114384ad2cfcfe2b52f9cdd33ada40d2ccb94b95b90ab7c13d4267143fe6` | Match |

| `31-test-app-installation.txt` | `2c9a319e94952903fecd63d67de9b7bf4f2e11d8510493d46126bc31e6f3a71c` | Match |

| `32-app-launch.txt` | `e07f71c708a316727bdaff63bad8e6abd9dce68fc2bba456c0096bf52e2d1075` | Match |

| `33-app-process-identification.webp` | `38e9759af050bf3a8829b03e474826c51999fcbe5c3bbca00a377d63c7fc6fd4` | Not listed under this name / no matching digest |

| `34-app-logcat.txt` | `de1b028a3090d65c31703feae8e6ba1ddb022681c76bcc7a5dedae80749a7930` | Match |

| `35-app-process-id.txt` | `f4e8148ead63b5ccfa7215b835a261eefcd722acab3976cc2fabafc34f0a4623` | Matches recorded 34-app-process-id.txt |

| `36-app-logcat.txt` | `92c02cb4230f85ffbde1603219b38e0275106c9b7e6372b4a5698c82b2c0e8f0` | Match |

| `37-sensitive-log-review.txt` | `c3f5039879fb554a5f7352421d3ff4726da55b55a14bcab3bffaf93bc578d19d` | Match |

| `38-sandbox-identity.txt` | `1a5fe97216077b7eea6f70f93ffdc03404149f3599de694393379155c426a8e7` | Match |

| `39-sandbox-directory.txt` | `cb9d52fb7015f799f0e06a5a15b3239e53feee8ce0bba8913d623d9f9da346c4` | Match |

| `40-deep-link-test.txt` | `c273456e91a4b698f6a26c1d5a7cccdc2d8595df2d4b943287adaa90787c2dee` | Match |

| `41-test-end.txt` | `670248c7d76ab7c1e97cc15945700460e8762d6425f8f44e9cb58a9039434074` | Not listed under this name / no matching digest |

| `42-evidence-inventory.txt` | `187c16e9dd172a1933b6444c3323dd5b3a3639df837c1cf3e0b0ab1c31f91db0` | Not listed under this name / no matching digest |

| `43-evidence-sha256.txt` | `851aeba75be653ec937ccc1c9d7edbbefde3cf01bc03e14851f7b0796efd63ed` | Not listed under this name / no matching digest |

Duplicate 38 byte equality: True.

Recorded manifest entries not available under original names: `33-app-process-id.txt`, `34-app-process-id.txt`, `35-sensitive-log-review.txt`, `37-sandbox-directory.txt`, `38-sandbox-directory.txt`, `app.apk`. The APK is not mounted; its digest is recorded only. The inventory and hash files have narrower globs than the final numbering; 41–43 and screenshot were not covered by original hash list. Do not silently rename evidence or treat duplicate files as separate tests.

## 8. Coverage and limitations

| OWASP MASVS area | Coverage                                           |
| ---------------- | -------------------------------------------------- |
| STORAGE          | Partial; manifest and sandbox only                 |
| CRYPTO           | Blocked                                            |
| AUTH             | Blocked                                            |
| NETWORK          | Partial; manifest/runtime configuration only       |
| PLATFORM         | Partial; manifest and run-as                       |
| CODE             | Partial; resource inventory, no Java source review |
| RESILIENCE       | Partial; signature and debug restrictions          |
| PRIVACY          | Partial; brief log and SDK inventory               |

## 9. Recommended follow-up

1. Confirm authorization and use an isolated test build with synthetic data.
2. Resolve JADX path using the verified absolute APK path; confirm output exists before repeating commands 21–29. Preserve failed evidence.
3. Correct command 30 to the actual package and record fresh targeted metadata. Do not reinstall unnecessarily.
4. Validate storage, TLS, WebView, crypto, session and component behavior only within authorized scope.
5. Regenerate a complete evidence manifest covering all final files except the manifest itself; preserve original hashes and document filename discrepancies. Redact unrelated installed apps and sensitive raw logs before publishing to GitHub.
6. Disable USB debugging after assessment if no longer needed.

## 10. Conclusion

All 43 numbered evidence items are accounted for. The strongest demonstrated security control is non-debuggable run-as denial; the strongest configuration concerns are cleartext permission and backup eligibility. Ten static-analysis operations (JADX plus nine dependent searches) failed or were blocked. No confirmed exploitable vulnerability was established. Phase 3 evidence collection is closed, but full application security assessment remains incomplete pending authorized retesting.
