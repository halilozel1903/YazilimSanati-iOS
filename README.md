# Yazılım Sanatı iOS

[![CI](https://github.com/halilozel1903/YazilimSanati-iOS/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/YazilimSanati-iOS/actions/workflows/ci.yml)

The code of the iOS articles from the blog Yazılım Sanatı: five playgrounds about Swift basics and three small UIKit apps.

## Playgrounds

| Playground | Topic |
| --- | --- |
| [Array](Array.playground/Contents.swift) | Adding, removing, sorting and filtering |
| [ForLoop](ForLoop.playground/Contents.swift) | Ranges, `where`, nested loops, arrays and dictionaries |
| [WhileLoops](WhileLoops.playground/Contents.swift) | `while` and `repeat` |
| [Break](Break.playground/Contents.swift) | Ending a loop |
| [Continue](Continue.playground/Contents.swift) | Skipping a turn, labeled loops |

## Apps

| CocoaPods example | Safari example | The page in the app |
| :---: | :---: | :---: |
| <img src="docs/screenshots/cocoapods.png" width="220" alt="CocoaPods example"> | <img src="docs/screenshots/start.png" width="220" alt="Safari example"> | <img src="docs/screenshots/safari.png" width="220" alt="The page in the app"> |

| App | What it shows |
| --- | --- |
| [CocoaPodsKullanimi](CocoaPodsKullanimi) | Adding [MBProgressHUD](https://github.com/matej/MBProgressHUD) with CocoaPods |
| [CarthageKullanimi](CarthageKullanimi) | Adding the same library with Carthage, as an XCFramework |
| [SFSafariViewController](SFSafariViewController) | Opening a web page inside the app |

The libraries are not part of the repository. Install them first:

```sh
cd CocoaPodsKullanimi && pod install
open CocoaPodsKullanimi.xcworkspace
```

```sh
cd CarthageKullanimi && carthage bootstrap --use-xcframeworks --platform iOS
open CarthageKullanimi.xcodeproj
```

The apps need Xcode 27 and run on iOS 17 or later. For a new project, prefer Swift Package Manager: CocoaPods is [moving to a read-only spec repository](https://blog.cocoapods.org/CocoaPods-Specs-Repo/).
