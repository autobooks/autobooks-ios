# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is the **Autobooks iOS SDK distribution repository**. It distributes pre-built xcframeworks for integrating Autobooks payment features (including Tap to Pay on iPhone) into iOS apps. This is not a source code repository—it contains binary frameworks only, and the SDK's release process writes its contents.

## Distribution Methods

- **Swift Package Manager**: via `Package.swift`
- **Manual install**: drag xcframeworks from `Frameworks/` directory

## Framework Variants

| Framework | Description |
|-----------|-------------|
| `Autobooks.xcframework` | Full SDK with Worldpay support (requires `triPOSMobileSDK.xcframework`) |
| `Autobooks-FiservOnly.xcframework` | Smaller SDK without Worldpay |
| `triPOSMobileSDK.xcframework` | Worldpay dependency of the full SDK |

Each framework ships `ios-arm64` and `ios-arm64_x86_64-simulator` slices.

## Common Commands

### Prepare frameworks for SPM distribution
```bash
./zip.sh
```
This zips all xcframeworks into `ZippedFrameworks/` and writes their Swift package checksums to `ZippedFrameworks/checksums.txt`.

### Update version
1. Update URLs and checksums in `Package.swift` (after running `zip.sh`); the URLs name the release tag (`raw/X.Y.Z/ZippedFrameworks/…`)
2. Update `README.md` and `CHANGELOG.md`
3. Land the change on `main` through a pull request (direct pushes are refused)
4. Tag the release `X.Y.Z` and create the GitHub release from its changelog section

## Key Files

- `Frameworks/` - Pre-built xcframeworks for manual installation
- `ZippedFrameworks/` - Zipped frameworks with checksums for SPM binary targets
- `Package.swift` - Swift Package Manager manifest
- `README.md`, `CHANGELOG.md` - Integration guide and public changelog
- `Autobooks.podspec` - Spec of 2.4.1, the last version published to CocoaPods, where the pod is deprecated. Don't update it or publish from it.

## Requirements

See `README.md` for the current iOS, Xcode and Tap to Pay requirements.
