//
//  File.swift
//
//
//  Created by Yusuf Tekin on 4.07.2024.
//

import PhotosUI
import SwiftUI
import Localization

public struct MultipleImagePicker: UIViewControllerRepresentable {
    public var selectedMediaList: [MediaAsset]
    public var progress: Progress
    public var errorHandler: ((String) -> Void)?
    public var onSelected: (([MediaAsset]) -> Void)?

    public init(
        selectedMediaList: [MediaAsset],
        progress: Progress = Progress(),
        errorHandler: ((String) -> Void)? = nil,
        onSelected: (([MediaAsset]) -> Void)? = nil
    ) {
        self.selectedMediaList = selectedMediaList
        self.progress = progress
        self.errorHandler = errorHandler
        self.onSelected = onSelected
    }

    public func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration(photoLibrary: PHPhotoLibrary.shared())
        let count = selectedMediaList.filter({ $0.source == .camera || $0.source == .uploaded }).count
        config.selectionLimit = MediaPickerLimits.mediaCount - count
        config.preselectedAssetIdentifiers = selectedMediaList.compactMap({ $0.source == .gallery ? $0.identifier : nil })
        config.preferredAssetRepresentationMode = .current
        config.filter = .images

        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }

    public func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    public func saveNewMediaList(_ newList: [MediaAsset], identifierList: [String]) {
        var selectedMediaList = self.selectedMediaList
        selectedMediaList.removeAll { item in
            if item.source == .gallery {
                if identifierList.contains(item.id) {
                    return false
                }
                guard let url = item.url else { return false }
                if FileManager.default.fileExists(atPath: url.path) {
                    try? FileManager.default.removeItem(at: url)
                }
                return true
            }
            return false
        }
        selectedMediaList.append(contentsOf: newList)
        onSelected?(selectedMediaList)
    }

    public class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: MultipleImagePicker
        // var progress: Progress = Progress(totalUnitCount: 0)
        var selectedMediaList: [MediaAsset] = []
        var allowSelections = true

        public init(_ parent: MultipleImagePicker) {
            self.parent = parent
        }

        func makeIndicator(picker: PHPickerViewController) -> UIView {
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

            // Create DispatchGroup
            let g = DispatchGroup()

            results.forEach { result in
                g.enter()

                let provider = result.itemProvider
                if provider.canLoadObject(ofClass: UIImage.self) {
                    DispatchQueue.global().async {
                        self.loadImage(result: result, g: g)
                    }
                } else if provider.hasItemConformingToTypeIdentifier(AVFileType.mov.rawValue) {
                    DispatchQueue.global().async {
                        self.checkSizeAndDuration(picker: picker, result: result, typeIdentifier: AVFileType.mov.rawValue, g: g)
                    }
                } else if provider.hasItemConformingToTypeIdentifier("public.movie") {
                    DispatchQueue.global().async {
                        self.checkSizeAndDuration(picker: picker, result: result, typeIdentifier: "public.movie", g: g)
                    }
                } else {
                    g.leave() // Gereksiz işlemi bırak
                }
            }
            let identifierList = results.map({ $0.assetIdentifier! })
            g.notify(queue: .main) {
                self.parent.saveNewMediaList(self.selectedMediaList, identifierList: identifierList)
                picker.dismiss(animated: true)
            }
        }

        func checkSizeAndDuration(picker: PHPickerViewController, result: PHPickerResult, typeIdentifier: String, g: DispatchGroup) {
            let provider = result.itemProvider
            provider.loadInPlaceFileRepresentation(forTypeIdentifier: typeIdentifier) { url, _, _ in
                if let url {
                    let asset = AVURLAsset(url: url)
                    let durationInSeconds = CMTimeGetSeconds(asset.duration)
                    let fileSize = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0

                    if durationInSeconds > MediaPickerLimits.videoDuration || fileSize > MediaPickerLimits.videoSize {
                        self.parent.errorHandler?(
                            String(
                                format: "Videolar için en fazla %@MB ve $@ saniye\nFotoğraflar için en fazla %@MB",
                                MediaPickerLimits.videoSizeValue,
                                MediaPickerLimits.videoDuration,
                                MediaPickerLimits.imageSizeValue
                            )
                        )
                        g.leave()
                    } else {
                        if typeIdentifier == AVFileType.mov.rawValue {
                            self.loadQuicktimeVideo(result: result, g: g)
                        } else {
                            self.loadPublicVideo(result: result, g: g)
                        }
                    }
                } else {
                    g.leave()
                }
            }
        }

        func loadImage(result: PHPickerResult, g: DispatchGroup) {
            let provider = result.itemProvider
            let identifier = result.assetIdentifier!

            let progress = provider.loadObject(ofClass: UIImage.self) { reading, error in
                if let image = reading as? UIImage, error == nil {
                    if let data = image.jpegData(compressionQuality: 1.0), data.count < MediaPickerLimits.imageSize {
                        let fileIdentifier = identifier.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? identifier.replacingOccurrences(of: "/", with: "")
                        let fileName = "\(fileIdentifier).jpg"
                        let fileURL = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(fileName)
                        do {
                            try data.write(to: fileURL, options: .withoutOverwriting)
                        } catch {
                            print("Error saving image: \(error.localizedDescription)")
                        }
                        self.selectedMediaList.append(MediaAsset(id: identifier, source: .gallery, url: fileURL))
                    } else {
                        self.parent.errorHandler?(
                            String(
                                format: "Videolar için en fazla %@ saniye\nFotoğraflar için en fazla %@MB",
                                MediaPickerLimits.videoDuration,
                                MediaPickerLimits.imageSizeValue
                            )
                        )
                    }
                } else {
                    self.parent.errorHandler?(
                        String(
                            format: "Videolar için en fazla %@ saniye\nFotoğraflar için en fazla %@MB",
                            MediaPickerLimits.videoDuration,
                            MediaPickerLimits.imageSizeValue
                        )
                    )
                    print("Error loading image: \(error?.localizedDescription ?? "Unknown error")")
                }
                g.leave()
            }
            parent.progress.totalUnitCount += progress.totalUnitCount
            parent.progress.addChild(progress, withPendingUnitCount: progress.totalUnitCount)
        }

        func loadQuicktimeVideo(result: PHPickerResult, g: DispatchGroup) {
            let provider = result.itemProvider
            let identifier = result.assetIdentifier!

            let progress = provider.loadFileRepresentation(forTypeIdentifier: AVFileType.mov.rawValue) { url, error in
                if let url = url, error == nil {
                    let fileName = (identifier.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? identifier.replacingOccurrences(of: "/", with: "")) + "." + url.pathExtension
                    let newUrl = URL(fileURLWithPath: NSTemporaryDirectory() + fileName)
                    do {
                        if !FileManager.default.fileExists(atPath: newUrl.path) {
                            try FileManager.default.copyItem(at: url, to: newUrl)
                        }
                        self.selectedMediaList.append(MediaAsset(id: identifier, source: .gallery, url: newUrl))
                    } catch {
                        print("Error copy", error)
                        print("Error url", url)
                        print("Error newurl", newUrl)
                    }
                }
                g.leave()
            }
            parent.progress.totalUnitCount += progress.totalUnitCount
            parent.progress.addChild(progress, withPendingUnitCount: progress.totalUnitCount)
        }

        func loadPublicVideo(result: PHPickerResult, g: DispatchGroup) {
            let provider = result.itemProvider
            let identifier = result.assetIdentifier!
            let progress = provider.loadFileRepresentation(forTypeIdentifier: "public.movie") { url, error in
                if let url = url, error == nil {
                    let fileName = (identifier.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? identifier.replacingOccurrences(of: "/", with: "")) + "." + url.pathExtension
                    let newUrl = URL(fileURLWithPath: NSTemporaryDirectory() + fileName)
                    do {
                        if !FileManager.default.fileExists(atPath: newUrl.path) {
                            try FileManager.default.copyItem(at: url, to: newUrl)
                        }
                        self.selectedMediaList.append(MediaAsset(id: identifier, source: .gallery, url: newUrl))
                    } catch {
                        print("Error copy", error)
                        print("Error url", url)
                        print("Error newurl", newUrl)
                    }
                }
                g.leave()
            }
            parent.progress.totalUnitCount += progress.totalUnitCount
            parent.progress.addChild(progress, withPendingUnitCount: progress.totalUnitCount)
        }
    }
}
