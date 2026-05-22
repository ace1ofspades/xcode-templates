//
//  File.swift
//
//
//  Created by Yusuf Tekin on 9.04.2024.
//

import PhotosUI
import SwiftUI

public struct SingleImagePicker: UIViewControllerRepresentable {
    var onSelect: (URL) -> Void
    var progress: Progress = Progress()
    
    public init(onSelect: @escaping (URL) -> Void) {
        self.onSelect = onSelect
    }

    public func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration(photoLibrary: PHPhotoLibrary.shared())
        config.filter = .images
        config.selectionLimit = 1
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }

    public func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    public class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: SingleImagePicker
        var selectedMediaList: [MediaAsset] = []
        var allowSelections = true

        public init(_ parent: SingleImagePicker) {
            self.parent = parent
        }

        public func makeIndicator(picker: PHPickerViewController) -> UIView {
            let progressView = UIProgressView(progressViewStyle: .bar)
            progressView.observedProgress = parent.progress
            progressView.frame = CGRect(x: 20, y: 44, width: picker.view.frame.width - 40, height: 2)
            progressView.tintColor = .blue
            return progressView
        }

        public func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            guard allowSelections else {
                return
            }
            allowSelections = false

            let indicator = makeIndicator(picker: picker)
            picker.view.addSubview(indicator)

            let g = DispatchGroup()

            results.forEach { result in
                g.enter()

                let provider = result.itemProvider
                if provider.canLoadObject(ofClass: UIImage.self) {
                    DispatchQueue.global().async {
                        self.loadImage(result: result, g: g)
                    }
                } else {
                    g.leave() // Gereksiz işlemi bırak
                }
            }
            g.notify(queue: .main) {
                picker.dismiss(animated: true)
            }
        }

        func loadImage(result: PHPickerResult, g: DispatchGroup) {
            let provider = result.itemProvider
            let identifier = result.assetIdentifier!

            let progress = provider.loadObject(ofClass: UIImage.self) { reading, error in
                if let image = reading as? UIImage, error == nil {
                    if let data = image.jpegData(compressionQuality: 1.0) {
                        let fileIdentifier = identifier.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? identifier.replacingOccurrences(of: "/", with: "")
                        let fileName = "\(fileIdentifier).jpg"
                        let fileURL = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(fileName)
                        do {
                            try data.write(to: fileURL, options: .withoutOverwriting)
                        } catch {
                            print("Error saving image: \(error.localizedDescription)")
                        }
                        DispatchQueue.main.async {
                            self.parent.onSelect(fileURL)
                        }
                    }
                } else {
                    print("Error loading image: \(error?.localizedDescription ?? "Unknown error")")
                }
                g.leave()
            }
            parent.progress.totalUnitCount += progress.totalUnitCount
            parent.progress.addChild(progress, withPendingUnitCount: progress.totalUnitCount)
        }
    }
}
