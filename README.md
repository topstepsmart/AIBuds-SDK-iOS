<div align="center">

<img src="https://docs-aibuds.github.io/img/logo.svg" alt="AIBuds SDK" width="112" />

# AIBuds SDK for iOS

**A modular iOS SDK for building connected AI wearable experiences.**

Connect smart glasses, earbuds, speakers, watches, badges, and other AI devices with a unified device, media, voice, and AI stack.

<a href="https://docs-aibuds.github.io/" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/SDK-AIBuds%20for%20iOS-7c3aed" alt="AIBuds SDK" /></a>
<a href="https://github.com/topstepsmart/AIBuds-SDK-iOS/releases/tag/1.0.0" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Pod-1.0.0-7c3aed?logo=cocoapods&amp;logoColor=white" alt="Pod version 1.0.0" /></a>
<a href="https://github.com/topstepsmart/AIBuds-SDK-iOS/releases/tag/1.0.0" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Release-v1.0.0-2563eb" alt="Release v1.0.0" /></a>
<a href="https://github.com/topstepsmart/AIBuds-SDK-iOS" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Nightly-v1.0.1--beta.37-22c55e" alt="Nightly v1.0.1-beta.37" /></a>

<a href="https://docs-aibuds.github.io/docs/getting-started/installation" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Platform-iOS%2015%2B-111827?logo=apple" alt="Platform iOS 15+" /></a>
<a href="https://docs-aibuds.github.io/docs/getting-started/quickstart" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Swift%20%7C%20Objective--C-supported-f97316?logo=swift&amp;logoColor=white" alt="Swift and Objective-C supported" /></a>
<a href="https://cocoapods.org/" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/CocoaPods-1.16%2B-ee3322?logo=cocoapods&amp;logoColor=white" alt="CocoaPods 1.16+" /></a>
<a href="./RELEASES/RELEASES.md" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Released-2026.08.24-10b981" alt="Released 2026.08.24" /></a>

<a href="https://github.com/topstepsmart/AIBuds-SDK-iOS/commits" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/github/last-commit/topstepsmart/AIBuds-SDK-iOS" alt="Last commit" /></a>
[![SDK license: Proprietary](https://img.shields.io/badge/SDK-Proprietary-475569)](./LICENSE)
[![Demo license: MIT](https://img.shields.io/badge/Demo-MIT-10b981)](./AIBudsSDK-Demo/LICENSE)
<a href="https://deepwiki.com/topstepsmart/AIBuds-SDK-iOS" target="_blank" rel="noopener noreferrer"><img src="https://img.shields.io/badge/Ask-DeepWiki-7c3aed?logo=readthedocs&logoColor=white" alt="Ask DeepWiki" /></a>

[Get Started](#-quick-start) · <a href="https://docs-aibuds.github.io/" target="_blank" rel="noopener noreferrer">Documentation</a> · <a href="https://docs-aibuds.github.io/api-reference" target="_blank" rel="noopener noreferrer">API Reference</a> · <a href="./CHANGELOG/CHANGELOG.md" target="_blank" rel="noopener noreferrer">Changelog</a> · <a href="./RELEASES/RELEASES.md" target="_blank" rel="noopener noreferrer">Releases</a>

English · <a href="https://docs-aibuds.github.io/zh-Hans/" target="_blank" rel="noopener noreferrer">简体中文文档</a>

</div>

---

## ✨ Overview

> **SDK license** — You may integrate the SDK into free and commercial apps. AI agents may assist with integration only. [Review the restrictions and exceptions](./LICENSE) before use.

AIBuds SDK is a modular framework for discovering, connecting, and interacting with supported AIBuds AI devices. Start quickly with the complete `AllInOne` package, or install only the CocoaPods subspecs your product needs.

- **Unified connectivity** — Device discovery, connection lifecycle, persistent device records, and Bluetooth communication.
- **Built for AI wearables** — Smart glasses, earbuds, earrings, speakers, watches, electronic badges, and more.
- **Rich device capabilities** — Device information, controls, audio, recording, camera, media transfer, live streaming, and firmware updates.
- **Integrated AI capabilities** — AI chat, streaming speech recognition, text-to-speech, summaries, translation, simultaneous interpretation, image generation, and Q&A.
- **Flexible architecture** — Use the complete SDK or compose a smaller integration from independent modules.
- **Production tooling** — Structured logs, crash reports, a local AI dashboard, video stabilization, and a comprehensive demo app.

> Availability depends on the connected device, installed SDK modules, and service configuration. Refer to the <a href="https://docs-aibuds.github.io/docs/intro" target="_blank" rel="noopener noreferrer">documentation</a> and your target device capabilities.

## 🧩 Features

| Area | Capabilities |
| --- | --- |
| Device connectivity | BLE discovery, device enrollment, connection management, auto-reconnect, and persistence |
| Device control | Device information, time sync, volume, EQ, ANC, wear detection, and input mapping |
| Audio and media | Audio recording, file import, Bluetooth photo transfer, RTSP and JPEG live streaming with audio, and RTMP publishing |
| AI services | AI chat, AI recording, streaming ASR, TTS, summaries, translation, interpretation, and AIGC |
| Voice assistant | Service authorization, wake and command handling, capability and mode management |
| Device maintenance | Firmware OTA, camera OTA, device apps, storage information, and factory reset |
| Diagnostics | Configurable logging, log export, crash reports, AI Dashboard, and video stabilization |

## 🚀 Quick Start

### Requirements

| Tool | Minimum version |
| --- | --- |
| iOS | 15.0 |
| Xcode | 26.0 |
| CocoaPods | 1.16.0 |

> Starting with `1.0.1-beta.10`, applications must target iOS 15.0 or later. The JPEG live streaming start API also requires the new `opusDataReceivedHandler` argument; pass `nil` when Opus audio is not needed.
>
> Starting with `1.0.1-beta.20`, the touch panel slide operations are named `leftTouchSlideBackwardToForward` and `leftTouchSlideForwardToBackward`; applications using the previous names must update their references.
>
> Starting with `1.0.1-beta.31`, replace `AIBudsAISDK.allSupportedLanguages(for:)` with `AIBudsAISDK.fetchSupportedLanguages(for:scenario:completion:)`. In Objective-C, replace `allSupportedLanguagesForVendor:` with `fetchSupportedLanguagesForVendor:scenario:completion:`. Specify the vendor and scenario.
>
> Starting with `1.0.1-beta.35`, read `videoRecordDirectionInfo` when the device is ready and use `device(_:didVideoRecordDirectionInfoChanged:)` for updates. This replaces `DeviceCameraAPI.requestQueryVideoRecordDirectionInfo(_:)` (`requestQueryVideoRecordDirectionInfoWithCompletion:` in Objective-C). The property may be `nil` if the information is unavailable.

### 1. Install the SDK

Use the complete package when you are evaluating the SDK or need most capabilities:

```ruby
platform :ios, '15.0'

target 'YourTargetName' do
  pod 'AIBudsSDK/AllInOne',
      :git => 'https://github.com/topstepsmart/AIBuds-SDK-iOS.git',
      :tag => '1.0.0'
end
```

For a smaller integration, select only the modules you need:

```ruby
target 'YourTargetName' do
  # ABMate BLE device communication
  pod 'AIBudsSDK/ABMate',
      :git => 'https://github.com/topstepsmart/AIBuds-SDK-iOS.git',
      :tag => '1.0.0'

  # Add one AI provider when required
  # pod 'AIBudsSDK/AI/StarBurst', :git => '...', :tag => '1.0.0'
  # pod 'AIBudsSDK/AI/MltCloud',  :git => '...', :tag => '1.0.0'
end
```

Use a local checkout while developing the SDK and app together:

```ruby
pod 'AIBudsSDK/AllInOne', :path => '../AIBuds-SDK-iOS'
```

> AIBuds SDK requires additional Podfile hooks for dynamic frameworks, private-header compatibility, and binary distribution. Copy the complete hooks from the <a href="https://docs-aibuds.github.io/docs/getting-started/installation" target="_blank" rel="noopener noreferrer">installation guide</a> to avoid dependency or archive failures.

Install the dependencies and open the generated workspace:

```bash
pod install
open YourProject.xcworkspace
```

### 2. Add Bluetooth permissions

Add both usage descriptions to the application target's `Info.plist`. SDK initialization returns `false` when either key is missing.

```xml
<key>NSBluetoothWhileInUseUsageDescription</key>
<string>This app uses Bluetooth to connect to AIBuds devices.</string>
<key>NSBluetoothAlwaysUsageDescription</key>
<string>This app uses Bluetooth to communicate with AIBuds devices.</string>
```

Microphone, local network, Bonjour, background modes, Wi-Fi information, and hotspot entitlements are required only for the features that use them. See <a href="https://docs-aibuds.github.io/docs/getting-started/installation" target="_blank" rel="noopener noreferrer">Permissions and Entitlements</a> for complete configuration snippets.

### 3. Initialize

Initialize the complete SDK from `AppDelegate` or `SceneDelegate`:

```swift
import AIBudsAllInOne

final class AppDelegate: UIResponder, UIApplicationDelegate, SDKDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        guard AIBudsAllInOneSDK.initialize(self) else {
            assertionFailure("AIBuds SDK initialization failed")
            return true
        }

        return true
    }
}
```

### 4. Discover devices

```swift
AIBudsSDK.startScanning(
    deviceFoundHandler: { device, isExistingDevice in
        print("Found \(device.name), RSSI: \(device.rssi)")
        print(isExistingDevice ? "Stored device" : "New device")
    },
    completion: {
        print("Scanning stopped")
    }
)
```

Convert a discovery result with `makeStorableDeviceFromDiscovered(_:)`, persist it with `StoredDevicesMgr`, and connect using `ConnectParams`. The <a href="https://docs-aibuds.github.io/docs/getting-started/quickstart" target="_blank" rel="noopener noreferrer">Quick Start guide</a> covers enrollment, connection, commands, delegate callbacks, and disconnection in both Swift and Objective-C.

## 📦 Modules

| CocoaPods subspec | Purpose | Use it for |
| --- | --- | --- |
| `AIBudsSDK/AllInOne` | Complete device, AI, voice, media, and diagnostic stack | Fast evaluation or full-featured products |
| `AIBudsSDK/Core` | Base types, Bluetooth orchestration, models, and protocols | The foundation of a custom integration |
| `AIBudsSDK/ABMate` | ABMate BLE protocol and device APIs | Devices using the ABMate protocol |
| `AIBudsSDK/FitCloudProOTA` | FitCloud Pro firmware update support | Devices using the FitCloud Pro OTA protocol |
| `AIBudsSDK/JieliOTA` | Jieli single-bank firmware update support | Devices using the Jieli OTA protocol |
| `AIBudsSDK/Audio` | Audio session, processing, and VAD | Voice and AI audio workflows |
| `AIBudsSDK/AI/StarBurst` | StarBurst AI provider | Products using StarBurst services |
| `AIBudsSDK/AI/MltCloud` | MltCloud AI provider | Products using MltCloud services |
| `AIBudsSDK/AI/Dashboard` | Local AI session dashboard | AI diagnostics and report inspection |
| `AIBudsSDK/VoiceAssistant` | On-device assistant authorization bridge | Offline voice assistants |
| `AIBudsSDK/LiveStream` | RTSP playback, JPEG live streaming with Opus/PCM audio, and RTMP publishing | Real-time audio/video experiences |
| `AIBudsSDK/VideoStabilization` | Six-axis imported video processing | Stabilizing smart-glasses recordings |
| `AIBudsSDK/Log/XLFacility` | Persistent logs and local log browser | Development and field diagnostics |
| `AIBudsSDK/CrashReporter` | Crash capture and persisted reports | Stability diagnostics |

Installing only `pod 'AIBudsSDK'` selects `Core`; it does not include ABMate, an AI provider, or optional features. See the <a href="https://docs-aibuds.github.io/docs/getting-started/installation" target="_blank" rel="noopener noreferrer">module reference</a> for the complete dependency graph.

## 🧪 Demo App

[`AIBudsSDK-Demo`](./AIBudsSDK-Demo) demonstrates device discovery and connection, controls, OTA, audio/video, AI services, voice assistant integration, logs, and crash reporting.

The demo's original code and project files are available under the [MIT License](./AIBudsSDK-Demo/LICENSE). The linked SDK remains subject to its [own license](./LICENSE).

```bash
cd AIBudsSDK-Demo
pod install
open AIBuds.xcworkspace
```

Before running the app:

1. Add the service-provider values required by your integration to `AIBudsSDK-Demo/AIBudsSDK-Demo/configs.plist`.
2. Select your development team and set a valid Bundle Identifier in Xcode.
3. Use a physical device to verify Bluetooth, hotspot, camera, and real-time media features.

## 📚 Documentation

| Resource | Description |
| --- | --- |
| <a href="https://docs-aibuds.github.io/" target="_blank" rel="noopener noreferrer">Documentation</a> | Installation, configuration, concepts, and feature guides |
| <a href="https://docs-aibuds.github.io/docs/getting-started/quickstart" target="_blank" rel="noopener noreferrer">Quick Start</a> | Initialization, discovery, enrollment, connection, and commands |
| <a href="https://docs-aibuds.github.io/api-reference" target="_blank" rel="noopener noreferrer">API Reference</a> | Framework, type, and method reference |
| <a href="https://docs-aibuds.github.io/docs/core/basic-features/overview" target="_blank" rel="noopener noreferrer">Core Features</a> | Device control, media, live streaming, and OTA |
| <a href="https://docs-aibuds.github.io/docs/ai/overview" target="_blank" rel="noopener noreferrer">AI Services</a> | Providers, sessions, and AI capabilities |
| <a href="https://docs-aibuds.github.io/docs/troubleshooting/common-issues" target="_blank" rel="noopener noreferrer">Troubleshooting</a> | Installation, initialization, discovery, and connection issues |
| <a href="https://docs-aibuds.github.io/zh-Hans/" target="_blank" rel="noopener noreferrer">中文文档</a> | Complete Simplified Chinese documentation |

## 🛠️ FAQ

<details>
<summary><strong>Why does SDK initialization return false?</strong></summary>

First verify that both `NSBluetoothWhileInUseUsageDescription` and `NSBluetoothAlwaysUsageDescription` are present in the application target's `Info.plist`. Then confirm that your initialization code matches the modules installed in the Podfile.

</details>

<details>
<summary><strong>Should I use AllInOne or a modular installation?</strong></summary>

Choose `AllInOne` for prototypes, evaluation, and products that need most capabilities. For a production app exposing a limited feature set, select individual subspecs to reduce dependencies and application size.

</details>

<details>
<summary><strong>Why should I open the .xcworkspace file?</strong></summary>

CocoaPods integrates the SDK and its third-party dependencies into the generated workspace. After `pod install`, open `.xcworkspace` instead of the original `.xcodeproj`.

</details>

## 📄 Release and License

- Latest stable release: `1.0.0` — August 24, 2026
- Latest prerelease: `1.0.1-beta.37` — December 18, 2026
- Release notes: <a href="./CHANGELOG/CHANGELOG.md" target="_blank" rel="noopener noreferrer">CHANGELOG</a> · <a href="./RELEASES/RELEASES.md" target="_blank" rel="noopener noreferrer">RELEASES</a>

### Licensing and AI assistance

- **[Proprietary SDK](./LICENSE)** — Integration is royalty-free. You may distribute the required binaries within free or commercial apps. Standalone redistribution is prohibited.
- **[Demo app](./AIBudsSDK-Demo/LICENSE)** — The original sample code and project files remain MIT-licensed.
- **Other components** — The [Flutter plugin](./Others/FlutterPlugin/aibuds-live-stream-flutter/LICENSE) and third-party dependencies retain their own licenses. Earlier copies retain the terms under which they were distributed.

AI agents may use public documentation, API declarations and examples to configure dependencies, generate integration code and tests, and troubleshoot issues. See [AGENTS.md](./AGENTS.md) for guidance.

**Do not reverse engineer the SDK, manually or with AI, or use proprietary SDK materials for model training or fine-tuning.** The [SDK license](./LICENSE) preserves mandatory legal exceptions and third-party rights. These restrictions do not prevent apps from using documented AI features.

---

<div align="center">

If AIBuds SDK helps your project, consider giving the repository a ⭐️ and following future releases.

<a href="https://docs-aibuds.github.io/" target="_blank" rel="noopener noreferrer">Read the Docs</a> · <a href="https://github.com/topstepsmart/AIBuds-SDK-iOS/issues" target="_blank" rel="noopener noreferrer">Report an Issue</a>

</div>
