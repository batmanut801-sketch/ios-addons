// File Picker addon
//
// What it fixes: SwiftUI's .fileImporter can grey out .ipa files, and some third-party
// signers break it. This wraps UIDocumentPickerViewController with asCopy: true, so iOS
// copies the picked file into the app's own temp folder before the pick returns. That
// copy needs no security scope and works for On My iPhone, iCloud Drive and other apps'
// folders.
//
// Tested in: PrivacyLens (batmanut801-sketch/privacylens), PrivacyLens/PrivacyLens/Views/ReportsView.swift
//
// Usage:
//
//   .sheet(isPresented: $showPicker) {
//       DocumentPicker(
//           onPick: { urls in
//               showPicker = false
//               for url in urls { importFile(url: url) }
//           },
//           onCancel: { showPicker = false }
//       )
//       .ignoresSafeArea()
//   }
//
// Check the file type yourself after you pick it (for example url.pathExtension.lowercased() == "ipa").

import SwiftUI
import UIKit

/// UIKit document picker that copies the picked file into the app's own temporary folder
/// (`asCopy: true`). The copy needs no security scope, works for On My iPhone folders,
/// iCloud Drive and other apps' folders, and lets iCloud files download before the pick returns.
struct DocumentPicker: UIViewControllerRepresentable {
    var onPick: ([URL]) -> Void
    var onCancel: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.item], asCopy: true)
        picker.allowsMultipleSelection = true
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        private let parent: DocumentPicker

        init(_ parent: DocumentPicker) {
            self.parent = parent
        }

        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            parent.onPick(urls)
        }

        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            parent.onCancel()
        }
    }
}
