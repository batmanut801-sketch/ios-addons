# ios-addons

Small pieces of iOS code that were tested in real apps and fixed a real problem. Copy one into a new app when it hits the same problem.

## Addons

| Addon | What it fixes | First used in |
| --- | --- | --- |
| [File Picker](Addons/FilePicker/DocumentPicker.swift) | Files picker that lets you pick any file (for example `.ipa`) and works with third-party signers. The system copies the picked file into the app folder first. | PrivacyLens |

## Adding an addon

1. Make a folder under `Addons/<Name>/`.
2. Put the code file there, ready to copy into an Xcode project.
3. Add a row to the table above with what it fixes and the app where it works.

## License

MIT. See [LICENSE](LICENSE).
