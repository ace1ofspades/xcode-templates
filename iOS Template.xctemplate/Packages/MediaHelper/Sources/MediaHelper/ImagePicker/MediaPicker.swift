//
//  MediaPicker.swift
//
//
//  Created by Yusuf Tekin on 9.05.2024.
//

import PhotosUI
import SwiftUI

public protocol MediaPicker {
    var mediaList: [MediaAsset] { get set }
    var dragging: MediaAsset? { get set }
    var maximumCount: Int { get set }
    var totalCount: Int { get }
    var willUploadCount: Int { get }
    var emptyCount: Int { get }
    var galleryCountLeft: Int { get }
    var uploadStatus: Bool { get set }

    func setCover(item: MediaAsset) throws
    func setEngine(item: MediaAsset) throws

    var identifierList: [String] { get }

    func getPickerView(from source: MediaSource, selectionLimit: Int, binding: Binding<[MediaAsset]>, isVideoEnabled: Bool, errorHandler: ((String) -> Void)?) -> (any View)?
    func checkMicPermissions() -> Bool
    func checkCameraPermissions() -> Bool
}

// MARK: - MediaUploadViewModel Protocol

public class DefaultMediaPicker: ObservableObject, MediaPicker {
    @Published public var mediaList: [MediaAsset]
    @Published public var dragging: MediaAsset?
    @Published public var uploadStatus: Bool
    public var maximumCount: Int

    public init(
        mediaList: [MediaAsset] = [],
        dragging: MediaAsset? = nil,
        uploadStatus: Bool = false,
        maximumCount: Int = MediaPickerLimits.mediaCount
    ) {
        self.mediaList = mediaList
        self.dragging = dragging
        self.uploadStatus = uploadStatus
        self.maximumCount = maximumCount
    }

    public var totalCount: Int {
        mediaList.count
    }

    public var willUploadCount: Int {
        mediaList.filter({ $0.source != .uploaded }).count
    }

    public var identifierList: [String] {
        mediaList.compactMap({ $0.id })
    }

    public var emptyCount: Int {
        maximumCount - totalCount
    }

    public var galleryCountLeft: Int {
        let c = mediaList.filter({ $0.source != .gallery }).count
        return maximumCount - c
    }

    public func setCover(item: MediaAsset) throws {
        guard item.mediaType == .image else { throw MediaError.otherError("Video cannot be a cover") }

        if let index = mediaList.firstIndex(of: item) {
            do {
                mediaList.indices.forEach { index in
                    try? mediaList[index].setCover(false)
                }
                try mediaList[index].setCover(true)
            } catch let error as MediaError {
                throw error
            }
            return
        }

        throw MediaError.otherError("Item Not Found")
    }

    public func setEngine(item: MediaAsset) throws {
        guard item.mediaType == .video else { throw MediaError.otherError("Image cannot be an EngineVideo") }

        if let index = mediaList.firstIndex(of: item) {
            do {
                mediaList.indices.forEach { index in
                    try? mediaList[index].setEngine(false)
                }
                try mediaList[index].setEngine(true)
            } catch let error as MediaError {
                throw error
            }
            return
        }
        throw MediaError.otherError("Item Not Found")
    }

    @ViewBuilder
    public func getPickerView(
        from source: MediaSource,
        selectionLimit: Int,
        binding: Binding<[MediaAsset]>,
        isVideoEnabled: Bool,
        errorHandler: ((String) -> Void)? = nil
    ) -> (any View)? {
        if source == .camera {
            CameraPicker(selectedMediaList: binding, isVideoEnabled: isVideoEnabled, errorHandler: errorHandler)
        } else if source == .gallery {
            ImagePicker(selectedMediaList: binding, isVideoEnabled: isVideoEnabled, selectionLimit: selectionLimit, errorHandler: errorHandler)
        }
    }

    public func checkCameraPermissions() -> Bool {
        let cameraAuthorizationStatus = AVCaptureDevice.authorizationStatus(for: .video)
        if cameraAuthorizationStatus == .denied || cameraAuthorizationStatus == .restricted {
            return false
        }
        return true
    }

    public func checkMicPermissions() -> Bool {
        let microphoneAuthorizationStatus = AVCaptureDevice.authorizationStatus(for: .audio)
        if microphoneAuthorizationStatus == .denied || microphoneAuthorizationStatus == .restricted {
            return false
        }
        return true
    }
}
