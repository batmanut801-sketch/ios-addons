# File Picker addon

See [DocumentPicker.swift](DocumentPicker.swift) for the code.

## Why the picker can fail in a sideloaded app

The picker needs no entitlement on iOS. When it opens but picking a file does nothing, or the file is greyed out, the cause is one of these:

- SwiftUI's `.fileImporter` on a re-signed app. Use the UIKit picker with `UIDocumentPickerViewController(forOpeningContentTypes: [.item], asCopy: true)` instead.
- The app's bundle ID does not match the App ID on the certificate. The app still installs and runs, but the picker returns nothing. Change the bundle ID in the signer (LCSign, FlareStore, Feather) to match the certificate.
- Sharing or opening a file into an app needs `LSSupportsOpeningDocumentsInPlace` handled correctly; `asCopy: true` handles the in-app pick.

The "fix file import" toggle in some signers installs a small plugin that hooks the picker to force copy mode. With the code fix above, the toggle is not needed.

## Tested in

- PrivacyLens (batmanut801-sketch/privacylens)
- AdScan ipa-5 and up (batmanut801-sketch/adscan)
- Entitle 1.0.0 (batmanut801-sketch/entitle)
