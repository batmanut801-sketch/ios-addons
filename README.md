# ios-addons

Small pieces of iOS code that were tested in real apps and fixed a real problem. Copy one into a new app when it hits the same problem.

## Addons

| Addon | What it fixes | First used in |
| --- | --- | --- |
| [File Picker](Addons/FilePicker/DocumentPicker.swift) | Files picker that lets you pick any file (for example `.ipa`) and works with third-party signers. The system copies the picked file into the app folder first. | PrivacyLens |
| [Fast Mac Runner](Addons/FastMacBuild/runner.yml) | GitHub Actions jobs on `macos-15` can sit queued and get cancelled after 15 minutes when no arm64 runner is free. `macos-15-intel` gets a runner in seconds and still builds arm64. | adblocker, AdScan |

## Adding an addon

1. Make a folder under `Addons/<Name>/`.
2. Put the code file there, ready to copy into a project.
3. Add a row to the table above with what it fixes and the app where it works.

## License

MIT. See [LICENSE](LICENSE).
