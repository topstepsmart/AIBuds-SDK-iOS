# Contributing to AIBuds SDK for iOS

We welcome integration questions, bug reports, feature requests, documentation
corrections and improvements to the [demo app](./AIBudsSDK-Demo/).
Please follow the [code of conduct](./CODE_OF_CONDUCT.md).

**Suspected vulnerability or privacy issue?** Follow the
[security policy](./SECURITY.md) and keep the details private.

## Questions, bugs and feature requests

Check the [integration guide](./README.md) and search
[existing issues](https://github.com/topstepsmart/AIBuds-SDK-iOS/issues)
before opening a [new issue](https://github.com/topstepsmart/AIBuds-SDK-iOS/issues/new).

For integration questions or bugs, include what you can from this list.

- SDK version, CocoaPods subspecs, Xcode and iOS versions.
- iPhone or iPad model, connected accessory model and firmware version.
- Minimal steps or a small example using public APIs, ideally based on the demo.
- Expected and observed behavior, frequency and relevant error messages.

Remove keys, tokens, device identifiers, personal data, recordings and chat
content from code, logs and screenshots. Never upload your configured
`configs.plist` or a complete diagnostic archive.

For feature requests, describe your use case, what the current API allows
and what you would like to accomplish.

## Documentation and demo pull requests

1. Keep the change focused and link the relevant issue if one exists.
2. For documentation, check links and examples. For demo changes, follow the
   [demo setup instructions](./README.md#-demo-app) and test the affected flow.
3. Describe what changed and how you verified it. Mention any device or
   firmware requirements and identify steps you could not test.

The demo's original code and project files use the [MIT license](./AIBudsSDK-Demo/LICENSE).
The [SDK license](./LICENSE) covers the proprietary SDK. Report SDK issues
through public API examples. We do not accept modified SDK binaries or code
derived from prohibited reverse engineering. For AI-assisted integration,
follow [AGENTS.md](./AGENTS.md).
