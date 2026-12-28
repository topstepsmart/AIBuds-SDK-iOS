# RELEASES

## V1.0.1-beta.39 (Build 20261228001)

**Release date:** 2026-12-28

### Features

- Improved speech input language selection for AI features by preferring an exact regional match, then another supported variant of the same language, and finally the service's default language. When no input language is specified, applicable services apply the same matching rules to the device's system language.
- Added support for over-ear headphones, allowing them to be recognized and their battery levels to be interpreted correctly.
- Refined device capability definitions and added information about the device’s hardware configuration.
- Improved media file importing and video stabilization to reduce excessive memory and CPU usage and prevent related app crashes.
- Enhanced the file import demo with a before-and-after view for comparing video stabilization results.
- Added a new API to format device media storage by deleting all media files.
- Apps can now check whether the connected device supports the find-device feature.
- Added the following device information:
    - Image-enhancement post-processing algorithm currently in use.
    - Recommended maximum recording duration options for video and audio.
    - Minimum battery level required for taking photos, recording video or audio, and transferring files.
- Enhanced AI Asking capabilities.
- Improved AI service compatibility.
- Bundled ZipZap with the SDK to address security vulnerabilities in the upstream ZipZap SDK.
- Added support for the FitCloud Pro and Jieli OTA protocols.
- Improved Swift 6 compatibility for the Live Stream Flutter plugin.
- Fixed an issue where voice data callbacks were not invoked during AI chat sessions.
- Fixed an issue that could cause apps to crash during Jieli OTA updates.
- Improved media file importing so hotspot disconnections during an import now terminate the operation and invoke the completion callback with an error.
- Fixed a crash by upgrading MagicHelper to 2.13.2.
- Raised the minimum supported iOS version to 15.0 for Xcode 27 compatibility; integrating apps must update their deployment target accordingly.
- Added support for Jieli glasses without onboard storage, including receiving captured photos directly over Bluetooth.
- Fixed device type recognition for audio glasses.
- Added audio support for JPEG live streaming on compatible devices; existing calls to the JPEG live streaming start API must supply the new `opusDataReceivedHandler` argument, using `nil` if audio is not needed.
- Added RTMP publishing from JPEG frames and PCM audio through the Live Stream SDK and the iOS Flutter plugin bridge.
- Fixed an issue where an AI response containing no playable voice data could leave the playback state active and prevent subsequent user speech from starting a new question.
- Added support for mapping StarBurst music pause intents to stop-playback intents.
- Added support for mapping specific StarBurst audio-recording and video-recording intents in Spanish-language contexts to the existing intent command set.
- ABMate devices now support three additional AI solutions: WatchFun (WoQi), XKSmart (YanJie), and TopStep.
- Fixed the casing of the StarBurst `music.pause` intent alias so pause commands map correctly to stop playback.
- Added support for additional ABMate devices.
- Added support for setting AI recognition photo resolution, 12/24-hour time display, and video recording orientation on compatible ABMate devices.
- Apps can now check whether an ABMate device allows audio recording, video recording, and file transfers while charging.
- Increased the per-file download timeout for ABMate media imports from 5 to 30 minutes, allowing more time to transfer large files.
- Fixed an issue where ABMate devices could return outdated device information and status after disconnecting and reconnecting.
- Added support for right touch panel slide gestures on compatible ABMate devices.
- Renamed the touch panel slide operations to `leftTouchSlideBackwardToForward` and `leftTouchSlideForwardToBackward` (previously `touchSlideBackwardToForward` and `touchSlideForwardToBackward`); existing integrations must update references to the new names.
- Added a whisper mode toggle function that apps can assign to a device button or gesture on compatible devices.
- Fixed an issue where initiating a Bluetooth connection before the SDK finished loading stored devices could cause the connection callback to lose its peripheral reference, breaking subsequent service discovery and authentication.
- Canceling an ABMate media import now stops further downloads but keeps downloaded files and lets video stabilization finish. Once device transfer is complete, the remaining local processing cannot be canceled.
- Added hardware configuration information that indicates whether a device has a camera without onboard storage, so apps can use instant photo capture and JPEG streaming instead.
- Added hardware configuration information that indicates whether a device uses dual-microphone directional pickup, which requires users to wear the glasses for calls and AI conversations.
- Fixed a crash when receiving JPEG live streams from compatible ABMate devices, including streams with audio.
- Added support for receiving video recordings from compatible ABMate devices without onboard storage, including decoded images and audio, timestamps, and recording status.
- Fixed an issue where video recording callbacks were not triggered for ABMate devices after restarting the app.
- Fixed an issue where JPEG live streaming on ABMate devices could fail to restart after a Bluetooth disconnection and reconnection because the previous session was still considered active.
- Improved ABMate media file importing so a Bluetooth disconnection no longer aborts an in-progress import: downloads over the device hotspot keep running, device-side cleanup resumes after reconnection, and the import ends only if the device stays unreachable for 60 seconds or the hotspot closes.
- Added `mediaFileImportSuspended` and `mediaFileImportSuspendedTimeout` error codes so apps can distinguish an import that is waiting for the device to reconnect from one that has failed.
- Fixed an ABMate firmware update timeout (error `4019`) that could occur when StarBurst bridge commands shared the Bluetooth connection. The SDK now resumes sending queued firmware packets in order after a bridge write completes.
- Added support for compatible dual-battery ABMate glasses. `batteryStatusInfo` reports two entries, `.leftGlassesTemple` and `.rightGlassesTemple`, each with its own battery level and charging state. Left and right are from the wearer's perspective. Single-battery glasses continue to report `.glass`.
- **Breaking change:** Replaced `AIBudsAISDK.allSupportedLanguages(for:)` with `AIBudsAISDK.fetchSupportedLanguages(for:scenario:completion:)`. In Objective-C, replace `allSupportedLanguagesForVendor:` with `fetchSupportedLanguagesForVendor:scenario:completion:`. Specify the vendor and scenario.
- Added callbacks that let apps handle requests from compatible ABMate devices to start or stop AI audio recording on site or during a call.
- Streaming AI summaries can now include an HTML mind map in the final result when the service supports it.
- Fixed an issue where language validation could ignore differences in language support across speech recognition, simultaneous interpretation, and text translation.
- Apps can now access the current resolution setting for AI recognition photos on compatible ABMate devices.
- Exposed additional capabilities of ABMate devices.
- Apps can now read the current video recording orientation on compatible ABMate devices and check whether the device supports switching between portrait and landscape.
- **Breaking change:** Removed the `requestQueryVideoRecordDirectionInfo(_:)` method introduced in beta.34. Apps that used it should read `videoRecordDirectionInfo` when the device is ready and listen for orientation changes.
- Bump MagicHelper SDK to 2.15.0.
- Improved compatibility with battery data formats used by dual-battery ABMate glasses.
- Fixed an issue that could cause the app to crash due to excessive memory usage.
- Fixed an issue that could leave ABMate devices in camera firmware update mode if the user canceled the connection to the device’s Wi-Fi hotspot or the connection failed.
- Improved SDK stability.

## V1.0.0 (Build 20260824001)

**Release date:** 2026-08-24

### Features

- Initial release of the AIBuds SDK.
