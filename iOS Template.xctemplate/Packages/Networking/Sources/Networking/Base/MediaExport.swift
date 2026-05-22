//
//  MediaExport.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import AVKit
import Foundation

public enum MediaExportError: Error, LocalizedError {
    case unsupported
    case invalidURL

    // Hata açıklamaları
    public var errorDescription: String? {
        switch self {
        case .unsupported:
            return "Unsupported media type"
        case .invalidURL:
            return "Invalid URL"
        }
    }

    // Lokalize edilmiş hata açıklamaları
    public var localizedDescription: String {
        switch self {
        case .unsupported:
            return NSLocalizedString("The media type is not supported for export.", comment: "Unsupported media type error")
        case .invalidURL:
            return NSLocalizedString("The URL provided is invalid.", comment: "Invalid URL error")
        }
    }
}

public class MediaExport {
    public static func export(url: URL?) async throws -> URL {
        guard let url else { throw MediaExportError.invalidURL }

        // Check if the media is a video or an image
        if url.isVideo {
            guard let result = await exportVideo(url: url) else { throw MediaExportError.invalidURL }
            return result
        } else if url.isImage {
            guard let result = exportImage(url: url) else { throw MediaExportError.invalidURL }
            return result
        } else {
            throw MediaExportError.unsupported
        }
    }

    public static func exportVideo(url: URL?) async -> URL? {
        let date = Date()
        guard let url else { return nil }
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let compressedVideoURL = documentsPath.appendingPathComponent("compressedVideo.mp4")
        let asset = AVAsset(url: url)
        // Create an export session with the desired asset and preset
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPreset1280x720) else {
            print("Failed to create export session")
            return nil
        }

        // Create a video composition to set the frame rate
        let videoComposition = AVMutableVideoComposition(propertiesOf: asset)
        videoComposition.frameDuration = CMTimeMake(value: 1, timescale: 24) // 24 fps

        // Set the output URL and file type
        exportSession.outputURL = compressedVideoURL
        exportSession.outputFileType = .mp4

        // Set the file length limit to 100 MB (100 * 1024 * 1024 bytes)
        exportSession.fileLengthLimit = 100 * 1024 * 1024

        // Set the video composition to the export session
        exportSession.videoComposition = videoComposition

        if FileManager.default.fileExists(atPath: compressedVideoURL.path) {
            try! FileManager.default.removeItem(at: compressedVideoURL)
        }

        // Export the video
        return await withCheckedContinuation { continuation in
            exportSession.exportAsynchronously {
                switch exportSession.status {
                case .completed:
                    print("Export completed successfully")
                    continuation.resume(returning: compressedVideoURL)
                case .failed:
                    if let error = exportSession.error {
                        print("Export failed with error: \(error.localizedDescription)")
                    }
                    continuation.resume(returning: nil)
                case .cancelled:
                    print("Export cancelled")
                    continuation.resume(returning: nil)
                default:
                    break
                }
                print(date.timeIntervalSinceNow)
            }
        }
    }

    // Export an image (resize and compress)
    private static func exportImage(url: URL) -> URL? {
        guard let image = UIImage(contentsOfFile: url.path) else {
            print("Failed to load image")
            return nil
        }

        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let compressedImageURL = documentsPath.appendingPathComponent("compressedImage.jpg")

        // Resize the image (if necessary) and compress it
        let targetSize = CGSize(width: 1920, height: 1080) // Example size, you can change it
        let resizedImage = resizeImage(image: image, targetSize: targetSize)

        // Compress the image to JPEG with quality 0.8 (you can adjust the quality)
        if let jpegData = resizedImage.jpegData(compressionQuality: 0.8) {
            do {
                if FileManager.default.fileExists(atPath: compressedImageURL.path) {
                    try FileManager.default.removeItem(at: compressedImageURL)
                }
                try jpegData.write(to: compressedImageURL)
                print("Image export completed successfully")
                return compressedImageURL
            } catch {
                print("Failed to save compressed image: \(error)")
                return nil
            }
        } else {
            print("Failed to compress image")
            return nil
        }
    }

    // Helper function to resize an image
    private static func resizeImage(image: UIImage, targetSize: CGSize) -> UIImage {
        let size = image.size

        let widthRatio = targetSize.width / size.width
        let heightRatio = targetSize.height / size.height

        // Determine the scale factor that preserves aspect ratio
        let scaleFactor = min(widthRatio, heightRatio)

        // Compute the new size that fits the target size while preserving aspect ratio
        let newSize = CGSize(width: size.width * scaleFactor, height: size.height * scaleFactor)

        // Draw the resized image
        UIGraphicsBeginImageContextWithOptions(newSize, false, 0.0)
        image.draw(in: CGRect(origin: .zero, size: newSize))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        return resizedImage ?? image
    }
}

public extension URL {
    static let imageTypes: [String] = ["jpg", "jpeg", "png", "gif", "bmp", "tiff", "tif", "heic", "heif", "webp", "ico", "raw", "svg", "jfif"]
    static let videoTypes: [String] = ["mp4", "mov", "m4v", "avi", "flv", "wmv", "mkv", "webm", "mpeg"]

    // Check if the media is a video
    var isVideo: Bool {
        return Self.videoTypes.contains(pathExtension.lowercased())
    }

    // Check if the media is an image
    var isImage: Bool {
        return Self.imageTypes.contains(pathExtension.lowercased())
    }
}
