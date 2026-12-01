## Unreleased

* Support `qr` 4.x: migrated QR generation to the new `QrCode`/`QrPayload` API and `QrErrorCorrectLevel` enum
* Raised minimum Dart SDK to 3.11.0 (required by `qr` 4.x)
* Removed unused `barcode` dependency (it pinned `qr` to 3.x; barcodes are rendered by the built-in encoder)

## 1.0.1

* Improved package metadata with topics for better discoverability
* Fixed linter warnings (avoid_print, RegExp deprecation)
* Added .pubignore for cleaner package distribution
* Code cleanup: removed unnecessary comments

## 1.0.0

* Initial release
* Support 85+ NIIMBOT thermal printer models with automatic detection
* BLE communication using flutter_blue_plus
* Rich content printing: text, QR codes, barcodes (EAN13, CODE128, etc.), images
* Image support: local files, network URLs, and raw buffers
* Automatic printer model detection and protocol selection
* Text formatting: custom fonts, alignment, rotation
* Multiple print task types for different printer generations
* Complete API parity with React Native version
* Example app with 6 comprehensive demos
* iOS and Android support
