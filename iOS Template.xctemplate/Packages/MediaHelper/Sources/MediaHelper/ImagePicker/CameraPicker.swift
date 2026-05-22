//
//  File 2.swift
//
//
//  Created by Yusuf Tekin on 8.03.2024.
//

import AVKit
import Localization
import SwiftUI

public struct CameraPicker: UIViewControllerRepresentable {
    @Binding public var selectedMediaList: [MediaAsset]
    public var isVideoEnabled: Bool
    @Environment(\.presentationMode) var isPresented
    public var errorHandler: ((String) -> Void)?

    public init(
        selectedMediaList: Binding<[MediaAsset]>,
        isVideoEnabled: Bool,
        errorHandler: ((String) -> Void)? = nil
    ) {
        _selectedMediaList = selectedMediaList
        self.isVideoEnabled = isVideoEnabled
        self.errorHandler = errorHandler
    }

    public func makeUIViewController(context: Context) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .camera
        imagePicker.videoMaximumDuration = MediaPickerLimits.videoDuration
        imagePicker.delegate = context.coordinator
        if isVideoEnabled {
            imagePicker.mediaTypes = ["public.image", "public.movie"]
        } else {
            imagePicker.mediaTypes = ["public.image"]
        }
        return imagePicker
    }

    public func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {
    }

    public func makeCoordinator() -> Coordinator {
        return Coordinator(picker: self)
    }

    // Coordinator will help to preview the selected image in the View.
    public class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        public var picker: CameraPicker

        public init(picker: CameraPicker) {
            self.picker = picker
        }

        public func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            let identifier = UUID().uuidString

            if let url = info[.mediaURL] as? URL {
                let fileSize = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0

                if fileSize > MediaPickerLimits.videoSize {
                    self.picker.errorHandler?(
                        String(
                            format: "Videolar için en fazla %@MB ve $@ saniye\nFotoğraflar için en fazla %@MB",
                            MediaPickerLimits.videoSizeValue,
                            MediaPickerLimits.videoDuration,
                            MediaPickerLimits.imageSizeValue
                        )
                    )
                } else {
                    self.picker.selectedMediaList.append(MediaAsset(id: identifier, source: .camera, url: url))
                }
            } else if let originalImage = info[.originalImage] as? UIImage {
                var compression: CGFloat = 1.0 // Başlangıçta en yüksek sıkıştırma kalitesi
                let maxFileSize: Int = MediaPickerLimits.imageSize // Hedef boyut (15 MB)

                var imageData = originalImage.jpegData(compressionQuality: compression)
                while (imageData?.count ?? 0) > maxFileSize && (imageData?.count ?? 0) != 0 && compression != 0 {
                    compression -= 0.1 // Sıkıştırma kalitesini azalt
                    imageData = originalImage.jpegData(compressionQuality: compression)
                }

                if let imageData = imageData,
                   let fileURL = createFileURL(withData: imageData, identifier: identifier) {
                    self.picker.selectedMediaList.append(MediaAsset(id: identifier, source: .camera, url: fileURL))
                }
            }
            self.picker.isPresented.wrappedValue.dismiss()
        }

        func createFileURL(withData data: Data, identifier: String) -> URL? {
            let fileName = (identifier.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? identifier.replacingOccurrences(of: "/", with: "")) + ".jpg"
            let fileURL = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(fileName)

            do {
                try data.write(to: fileURL)
                return fileURL
            } catch {
                print("Error writing data to file: \(error.localizedDescription)")
                return nil
            }
        }
    }
}

public struct MultipleCameraPicker: UIViewControllerRepresentable {
    public var selectedMediaList: [MediaAsset] = []
    public var progress: Progress
    public var errorHandler: ((String) -> Void)?
    public var onSelected: (([MediaAsset]) -> Void)?

    public var isVideoEnabled: Bool
    @Environment(\.presentationMode) var isPresented

    public init(
        isVideoEnabled: Bool,
        progress: Progress = Progress(),
        errorHandler: ((String) -> Void)? = nil,
        onSelected: (([MediaAsset]) -> Void)? = nil
    ) {
        self.progress = progress
        self.errorHandler = errorHandler
        self.onSelected = onSelected
        self.isVideoEnabled = isVideoEnabled
    }

    public func makeUIViewController(context: Context) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .camera
        imagePicker.videoMaximumDuration = MediaPickerLimits.videoDuration
        imagePicker.delegate = context.coordinator
        if isVideoEnabled {
            imagePicker.mediaTypes = ["public.image", "public.movie"]
        } else {
            imagePicker.mediaTypes = ["public.image"]
        }
        return imagePicker
    }

    public func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {
    }

    public func makeCoordinator() -> Coordinator {
        return Coordinator(picker: self)
    }

    // Coordinator will help to preview the selected image in the View.
    public class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        public var picker: MultipleCameraPicker

        public init(picker: MultipleCameraPicker) {
            self.picker = picker
        }

        public func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            let identifier = UUID().uuidString

            if let url = info[.mediaURL] as? URL {
                let fileSize = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0

                if fileSize > MediaPickerLimits.videoSize {
                    self.picker.errorHandler?(
                        String(
                            format: "Videolar için en fazla %@MB ve $@ saniye\nFotoğraflar için en fazla %@MB",
                            MediaPickerLimits.videoSizeValue,
                            MediaPickerLimits.videoDuration,
                            MediaPickerLimits.imageSizeValue
                        )
                    )
                } else {
                    self.picker.selectedMediaList.append(MediaAsset(id: identifier, source: .camera, url: url))
                }
            } else if let originalImage = info[.originalImage] as? UIImage {
                var compression: CGFloat = 1.0 // Başlangıçta en yüksek sıkıştırma kalitesi
                let maxFileSize: Int = MediaPickerLimits.imageSize // Hedef boyut (15 MB)

                var imageData = originalImage.jpegData(compressionQuality: compression)
                while (imageData?.count ?? 0) > maxFileSize && (imageData?.count ?? 0) != 0 && compression != 0 {
                    compression -= 0.1 // Sıkıştırma kalitesini azalt
                    imageData = originalImage.jpegData(compressionQuality: compression)
                }

                if let imageData = imageData,
                   let fileURL = createFileURL(withData: imageData, identifier: identifier) {
                    self.picker.selectedMediaList.append(MediaAsset(id: identifier, source: .camera, url: fileURL))
                }
            }

            self.picker.onSelected?(self.picker.selectedMediaList)
            self.picker.isPresented.wrappedValue.dismiss()
        }

        func createFileURL(withData data: Data, identifier: String) -> URL? {
            let fileName = (identifier.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? identifier.replacingOccurrences(of: "/", with: "")) + ".jpg"
            let fileURL = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(fileName)

            do {
                try data.write(to: fileURL)
                return fileURL
            } catch {
                print("Error writing data to file: \(error.localizedDescription)")
                return nil
            }
        }
    }
}
