# CHANGELOG

## V1.0.1 build20261231001 (2026-12-31)

- Official release of AIBuds SDK 1.0.1.

## V1.0.1-beta.39 build20261228001 (2026-12-28)

- Fixed an issue that could leave ABMate devices in camera firmware update mode if the user canceled the connection to the device’s Wi-Fi hotspot or the connection failed.

## V1.0.1-beta.38 build20261223001 (2026-12-23)

- Fixed an issue that could cause the app to crash due to excessive memory usage.

## V1.0.1-beta.37 build20261218001 (2026-12-18)

- Bump MagicHelper SDK to 2.15.0.
- Improved compatibility with battery data formats used by dual-battery ABMate glasses.

## V1.0.1-beta.36 build20261217003 (2026-12-17)

- Improved compatibility with battery data formats used by dual-battery ABMate glasses.

## V1.0.1-beta.35 build20261217002 (2026-12-17)

- **Breaking change:** Removed `DeviceCameraAPI.requestQueryVideoRecordDirectionInfo(_:)` (Objective-C: `requestQueryVideoRecordDirectionInfoWithCompletion:`). Read `videoRecordDirectionInfo` when the device is ready and use `device(_:didVideoRecordDirectionInfoChanged:)` for subsequent updates. The property may be `nil` if the information is unavailable.

## V1.0.1-beta.34 build20261217001 (2026-12-17)

- Apps can now query the current video recording orientation on compatible ABMate devices and check whether the device supports switching between portrait and landscape.

## V1.0.1-beta.33 build20261216001 (2026-12-16)

- Apps can now access the current resolution setting for AI recognition photos on compatible ABMate devices.
- Exposed additional capabilities of ABMate devices.

## V1.0.1-beta.32 build20261215001 (2026-12-15)

- Added callbacks that let apps handle requests from compatible ABMate devices to start or stop AI audio recording on site or during a call.
- Streaming AI summaries can now include an HTML mind map in the final result when the service supports it.
- Fixed an issue where language validation could ignore differences in language support across speech recognition, simultaneous interpretation, and text translation.

## V1.0.1-beta.31 build20261214001 (2026-12-14)

- **Breaking change:** Replaced `AIBudsAISDK.allSupportedLanguages(for:)` with `AIBudsAISDK.fetchSupportedLanguages(for:scenario:completion:)`. In Objective-C, replace `allSupportedLanguagesForVendor:` with `fetchSupportedLanguagesForVendor:scenario:completion:`. Specify the vendor and scenario.

## V1.0.1-beta.30 build20261212001 (2026-12-12)

- Added support for compatible dual-battery ABMate glasses. `batteryStatusInfo` reports two entries, `.leftGlassesTemple` and `.rightGlassesTemple`, each with its own battery level and charging state. Left and right are from the wearer's perspective. Single-battery glasses continue to report `.glass`.

## V1.0.1-beta.29 build20261211001 (2026-12-11)

- Fixed an ABMate firmware update timeout (error `4019`) that could occur when StarBurst bridge commands shared the Bluetooth connection. The SDK now resumes sending queued firmware packets in order after a bridge write completes.

## V1.0.1-beta.28 build20261210001 (2026-12-10)

- Improved ABMate media file importing so a Bluetooth disconnection no longer aborts an in-progress import: downloads over the device hotspot keep running, device-side cleanup resumes after reconnection, and the import ends only if the device stays unreachable for 60 seconds or the hotspot closes.
- Added `mediaFileImportSuspended` and `mediaFileImportSuspendedTimeout` error codes so apps can distinguish an import that is waiting for the device to reconnect from one that has failed.

## V1.0.1-beta.27 build20261208001 (2026-12-08)

- Fixed an issue where JPEG live streaming on ABMate devices could fail to restart after a Bluetooth disconnection and reconnection because the previous session was still considered active.

## V1.0.1-beta.26 build20261206001 (2026-12-06)

- Fixed an issue where video recording callbacks were not triggered for ABMate devices after restarting the app.

## V1.0.1-beta.25 build20261205002 (2026-12-05)

- Added callbacks for video recordings streamed from compatible ABMate devices without onboard storage, providing original media, decoded images and audio, timestamps, and recording status.

## V1.0.1-beta.24 build20261205001 (2026-12-05)

- Fixed a crash when receiving JPEG live streams from compatible ABMate devices, including streams with audio.

## V1.0.1-beta.23 build20261201001 (2026-12-01)

- Apps can now check whether an ABMate device has a camera without onboard storage, in which case photos must be captured instantly and streamed as JPEG instead of being saved on the device.
- Apps can now check whether an ABMate device uses dual-microphone directional pickup, where calls and AI conversations work only when the user is wearing the glasses.

## V1.0.1-beta.22 build20261127001 (2026-11-27)

- Canceling an ABMate media import now stops further downloads but keeps downloaded files and lets video stabilization finish. Once device transfer is complete, the remaining local processing cannot be canceled.

## V1.0.1-beta.21 build20261125001 (2026-11-25)

- Fixed an issue where initiating a Bluetooth connection before the SDK finished loading stored devices could cause the connection callback to lose its peripheral reference, breaking subsequent service discovery and authentication.

## V1.0.1-beta.20 build20261123001 (2026-11-23)

- Added support for right touch panel slide gestures on compatible ABMate devices.
- Renamed the touch panel slide operations to `leftTouchSlideBackwardToForward` and `leftTouchSlideForwardToBackward` (previously `touchSlideBackwardToForward` and `touchSlideForwardToBackward`); existing integrations must update references to the new names.
- Added a whisper mode toggle function that apps can assign to a device button or gesture on compatible devices.

## V1.0.1-beta.19 build20261118001 (2026-11-18)

- Fixed an issue where ABMate devices could return outdated device information and status after disconnecting and reconnecting.

## V1.0.1-beta.18 build20261117001 (2026-11-17)

- Increased the per-file download timeout for ABMate media imports from 5 to 30 minutes, allowing more time to transfer large files.

## V1.0.1-beta.17 build20261116001 (2026-11-16)

- Apps can now check whether an ABMate device allows audio recording, video recording, and file transfers while charging.

## V1.0.1-beta.16 build20261114001 (2026-11-14)

- Added support for setting AI recognition photo resolution, 12/24-hour time display, and video recording orientation on compatible ABMate devices.

## V1.0.1-beta.15 build20261106001 (2026-11-06)

- Added support for additional ABMate devices.

## V1.0.1-beta.14 build20261105001 (2026-11-05)

- ABMate devices now support three additional AI solutions: WatchFun (WoQi), XKSmart (YanJie), and TopStep.
- Fixed the casing of the StarBurst `music.pause` intent alias so pause commands map correctly to stop playback.

## V1.0.1-beta.13 build20261013001 (2026-10-13)

- Added support for mapping specific StarBurst audio-recording and video-recording intents in Spanish-language contexts to the existing intent command set.

## V1.0.1-beta.12 build20261009001 (2026-10-09)

- Added support for mapping StarBurst music pause intents to stop-playback intents.

## V1.0.1-beta.11 build20260928001 (2026-09-28)

- Fixed an issue where an AI response containing no playable voice data could leave the playback state active and prevent subsequent user speech from starting a new question.

## V1.0.1-beta.10 build20260922001 (2026-09-22)

- Raised the minimum supported iOS version to 15.0 for Xcode 27 compatibility; integrating apps must update their deployment target accordingly.
- Added support for Jieli glasses without onboard storage, including receiving captured photos directly over Bluetooth.
- Fixed device type recognition for audio glasses.
- Added support for JPEG live streams with audio on compatible devices, providing both Opus audio and decoded PCM data.
- Updated the JPEG live streaming start API to include `opusDataReceivedHandler`; existing calls must supply this argument, using `nil` if audio is not needed.
- Added RTMP publishing from JPEG frames and PCM audio through the Live Stream SDK and the iOS Flutter plugin bridge.
- Bump MagicHelper SDK to 2.13.2 to fix a crash in the SDK.

## V1.0.1-beta.9 build20260909001 (2026-09-09)

- Bump MagicHelper SDK to 2.13.1.

## V1.0.1-beta.8 build20260907001 (2026-09-07)

- Fixed an issue that could cause apps to crash during Jieli OTA updates.
- Improved media file importing so hotspot disconnections during an import now terminate the operation and invoke the completion callback with an error.

## V1.0.1-beta.7 build20260903001 (2026-09-03)

- Fixed an issue where voice data callbacks were not invoked during AI chat sessions.

## V1.0.1-beta.6 build20260902002 (2026-09-02)

- Added support for the FitCloud Pro and Jieli OTA protocols.
- Improved Swift 6 compatibility for the Live Stream Flutter plugin.

## V1.0.1-beta.5 build20260902001 (2026-09-02)

- Enhanced AI Asking capabilities.
- Improved AI service compatibility.
- Bundled ZipZap with the SDK to address security vulnerabilities in the upstream ZipZap SDK.

## V1.0.1-beta.4 build20260830001 (2026-08-30)

- Apps can now check whether the connected device supports the find-device feature.
- Added the following device information:
  - Image-enhancement post-processing algorithm currently in use.
  - Recommended maximum recording duration options for video and audio.
  - Minimum battery level required for taking photos, recording video or audio, and transferring files.

## V1.0.1-beta.3 build20260829001 (2026-08-29)

- Improved media file importing and video stabilization to reduce excessive memory and CPU usage and prevent related app crashes.
- Enhanced the file import demo with a before-and-after view for comparing video stabilization results.
- Added a new API to format device media storage by deleting all media files.

## V1.0.1-beta.2 build20260826002 (2026-08-26)

- Added support for over-ear headphones, allowing them to be recognized and their battery levels to be interpreted correctly.
- Refined device capability definitions and added information about the device’s hardware configuration.
- Improved SDK stability.

## V1.0.1-beta.1 build20260826001 (2026-08-26)

- Improved speech input language selection for AI features by preferring an exact regional match, then another supported variant of the same language, and finally the service's default language. When no input language is specified, applicable services apply the same matching rules to the device's system language.

## V1.0.0 build20260824001 (2026-08-24)

- Initial release of the AIBuds SDK.
