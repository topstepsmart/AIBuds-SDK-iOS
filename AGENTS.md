# AI assistance with AIBuds SDK for iOS

Use the proprietary SDK only to help developers integrate it into applications.
Read the [SDK license](./LICENSE), especially sections 3–5. These instructions
do not change the license or override its exceptions.

## Integration workflow

- Start with the [README](./README.md), [official documentation](https://docs-aibuds.github.io/),
  public headers, public module declarations and [demo](./AIBudsSDK-Demo/).
- Configure CocoaPods dependencies, write application code and tests, and
  build and run the integration using documented APIs.
- Diagnose issues using compiler and linker messages, application code,
  documented behavior and relevant logs. Remove secrets and personal data
  before sharing diagnostics.

## Boundaries

- Do not decompile, disassemble or reconstruct proprietary SDK binaries.
- Do not use binary analysis, hooks, memory inspection, execution traces or
  traffic captures to infer private protocols, algorithms or undocumented APIs.
- Do not bypass protections or use prohibited analysis to clone the SDK.
- Do not delegate these activities to other tools or agents, or provide
  proprietary SDK materials for model training, fine-tuning or improvement.
- If a task requires a prohibited step, stop that step. Explain the limitation
  and offer a public API alternative or a minimal reproduction for
  [SDK support](https://github.com/topstepsmart/AIBuds-SDK-iOS/issues).

The [demo's MIT license](./AIBudsSDK-Demo/LICENSE) covers its original code and
project files. It does not cover the linked SDK. Respect separate licenses for
the Flutter plugin and third-party components, and the exceptions in section 5.
