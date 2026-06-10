# GameShelfCommon

`GameShelfCommon` is the shared UI and utility Swift Package for GameShelfSwiftUi.

## Responsibilities

- Design system tokens
- Shared SwiftUI components
- Shared view modifiers
- Common extensions

## Current Contents

```text
Sources/GameShelfCommon
├─ Components
├─ DesignSystem
└─ Extensions
```

## Dependency Rule

`GameShelfCommon` should only depend on:

```text
SwiftUI
Foundation
```

It must not depend on:

```text
GameShelfCore
GameShelfData
Feature modules
GameShelfSwiftUi app target
Alamofire
SwiftData
```

## Run Tests

```bash
cd Modules/GameShelfCommon
swift test
```
