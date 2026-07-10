## Setting
```bash
# 기존 iOS 프로젝트 루트에서 실행.
./scripts/download-rn-release.sh v0.1.0

PopPangBrownField/
├── Resources/
│   └── ReactNative/
│       ├── main.jsbundle
│       └── assets/
└── Vendor/
    └── PrebuiltReactNativeFrameworks/
        ├── Package.swift
        ├── Sources/
        └── Frameworks/

# local package 추가
File
→ Add Package Dependencies...
→ Add Local...
→ PopPangBrownField/Vendor/PrebuiltReactNativeFrameworks 선택

# JS Bundle Resource 추가
Target → Build Phases → Copy Bundle Resources
```

## 에러시
```bash
# build settings에서
other linker flags
-objc 추가

# build phases
link binary libraries
UniformTypeIdentifiers.framework 추가
```