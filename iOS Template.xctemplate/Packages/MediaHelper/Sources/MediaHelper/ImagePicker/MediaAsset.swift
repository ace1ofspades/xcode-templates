//
//  File 3.swift
//
//
//  Created by Yusuf Tekin on 18.03.2024.
//

import AVKit
import Foundation
import PhotosUI

public enum MediaError: Error {
    case typeIsNotVideo
    case typeIsNotImage
    case otherError(String) // Diğer özel hatalar için
}

public struct MediaAsset: Identifiable, Hashable, Codable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }

    public var id: String
    public var source: MediaSource
    public var url: URL?
    public var isCover: Bool = false
    public var isSound: Bool = false
    public var isUploaded: Bool = false
    public var player: AVPlayer?
    public var type: MediaType

    public init(id: String, source: MediaSource, url: URL?, isCover: Bool = false, isSound: Bool = false, isUploaded: Bool = false) {
        self.id = id
        self.source = source
        self.url = url
        self.isCover = isCover
        self.isSound = isSound
        self.isUploaded = isUploaded
        if let url = url {
            player = AVPlayer(url: url)
        }
        type = Self.getMediaType(url)
    }

    public enum CodingKeys: CodingKey {
        case id
        case source
        case url
        case isCover
        case isSound
        case isUploaded
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        source = try container.decode(MediaSource.self, forKey: .source)
        url = try? container.decode(URL.self, forKey: .url)
        isCover = try container.decode(Bool.self, forKey: .isCover)
        isSound = try container.decode(Bool.self, forKey: .isSound)
        isUploaded = try container.decode(Bool.self, forKey: .isUploaded)
        if let url = url {
            player = AVPlayer(url: url)
        }
        type = Self.getMediaType(url)
    }

    public var identifier: String {
        id
    }

    public var certainUrl: URL? {
        guard let url = url else { return nil }
        if source != .uploaded {
            let fileName = url.lastPathComponent
            return URL(fileURLWithPath: NSTemporaryDirectory() + fileName)
        }
        return url
    }

    public var mediaType: MediaType { type }

    public mutating func setCover(_ newValue: Bool) throws {
        guard mediaType == .image else { throw MediaError.typeIsNotImage }
        isCover = newValue
    }

    public mutating func setUploaded() throws {
        isUploaded = source == .uploaded
    }

    public mutating func setEngine(_ newValue: Bool) throws {
        guard mediaType == .video else { throw MediaError.typeIsNotVideo }
        isSound = newValue
    }

    public static func getMediaType(_ url: URL?) -> MediaType {
        guard let url = url else { return .unknown }

        if url.isVideo {
            return .video
        } else if url.isImage {
            return .image
        } else {
            return .unknown
        }
    }
}

fileprivate extension URL {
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
