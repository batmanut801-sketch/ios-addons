# ios-addons

Small pieces of iOS code that were tested in real apps and fixed a real problem. Copy one into a new app when it hits the same problem.

## Addons

| Addon | What it fixes | First used in |
| --- | --- | --- |
| [File Picker](Addons/FilePicker/DocumentPicker.swift) | Files picker that lets you pick any file (for example `.ipa`) and works with third-party signers. The system copies the picked file into the app folder first. | PrivacyLens, AdScan |
| [Fast Mac Runner](Addons/FastMacBuild/runner.yml) | GitHub Actions jobs on `macos-15` can sit queued and get cancelled after 15 minutes when no arm64 runner is free. `macos-15-intel` gets a runner in seconds and still builds arm64. | adblocker, AdScan, Entitle |

## Signing notes

A sideloaded app can install and run yet the file picker does nothing. Two rules for signers like LCSign, FlareStore and Feather:

1. The app's bundle ID (for example `com.frankie.adscan`) must match the App ID on the certificate. If they differ, the picker opens but picking a file does nothing. Edit the bundle ID in the signer to match the cert.
2. Use the code fix in [Addons/FilePicker](Addons/FilePicker/DocumentPicker.swift) (UIKit picker with `asCopy: true`). The signer's "fix file import" toggle only forces the same copy mode, so the app works without the toggle once the code is right.

There is no entitlement key for the file picker on iOS. Standard document picker and `fileImporter` need no entitlement.

## Adding an addon

1. Make a folder under `Addons/<Name>/`.
2. Put the code file there, ready to copy into a project.
3. Add a row to the table above with what it fixes and the app where it works.

## License

MIT. See [LICENSE](LICENSE).
