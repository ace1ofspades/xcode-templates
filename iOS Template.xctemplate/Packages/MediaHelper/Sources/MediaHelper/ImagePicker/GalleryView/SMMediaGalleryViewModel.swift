//
//  SMMediaGalleryViewModel.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 11.11.2024.
//

import AVKit
import Localization
import Photos
import SwiftUI

public protocol SMMediaGalleryViewModel: ObservableObject {
    var selectedIndex: Int { get set }
    var canDownload: Bool { get set }
    var showGallery: Bool { get set }
    var isPlaying: Bool { get set }
    var isLoading: Bool { get set }
    var mediaItems: [MediaAsset] { get }

    func onDownloadTap()
}

public class DefaultSMMediaGalleryViewModel: SMMediaGalleryViewModel {
    @Published public var selectedIndex: Int = 0
    @Published public var canDownload: Bool = false
    @Published public var showGallery: Bool = false
    @Published public var isPlaying: Bool = false
    @Published public var isLoading: Bool = false
    @Published public var downloadCompletion: (Bool) -> Void

    public let mediaItems: [MediaAsset]

    init(
        selectedIndex: Int,
        canDownload: Bool,
        showGallery: Bool,
        downloadCompletion: @escaping (Bool) -> Void = { _ in },
        mediaItems: [MediaAsset]
    ) {
        self.selectedIndex = selectedIndex
        self.canDownload = canDownload
        self.showGallery = showGallery
        self.downloadCompletion = downloadCompletion
        self.mediaItems = mediaItems
    }

    public func onDownloadTap() {
        checkPhotoLibraryPermission { status in
            if status {
                self.downloadMedia()
            } else {
//                self.coordinator?.presentPopup {
//                    CheckPopupView(
//                        okButtonTitle: "Ayarlara Git",
//                        icon: .permission,
//                        title: "Erişim İzni",
//                        message: "Sertifikanızı indirebilmeniz için galerinize erişim izni vermeniz gerekiyor. Lütfen ayarlardan izinleri kontrol edin.") { result in
//                            if result {
//                                guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else { return }
//                                if UIApplication.shared.canOpenURL(settingsURL) {
//                                    UIApplication.shared.open(settingsURL)
//                                }
//                            }
//                        }
//                }
            }
        }
    }

    private func checkPhotoLibraryPermission(completion: @escaping (Bool) -> Void) {
        let status = PHPhotoLibrary.authorizationStatus(for: .addOnly)
        switch status {
        case .authorized:
            completion(true)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization(for: .addOnly) { newStatus in
                DispatchQueue.main.async {
                    completion(newStatus == .authorized)
                }
            }
        default:
            completion(false)
        }
    }

    private func downloadMedia() {
        isLoading = true
        URLSession.shared.dataTask(with: mediaItems[selectedIndex].url!) { [downloadCompletion] data, _, error in
            self.isLoading = false
            guard let data = data, error == nil else {
                downloadCompletion(false)
                return
            }

            if let image = UIImage(data: data) {
                if let jpegData = image.jpegData(compressionQuality: 1.0) {
                    UIImageWriteToSavedPhotosAlbum(UIImage(data: jpegData)!, nil, nil, nil)
                    downloadCompletion(true)
                } else {
                    downloadCompletion(false)
                }
            } else {
                downloadCompletion(false)
            }
        }.resume()
    }
}
