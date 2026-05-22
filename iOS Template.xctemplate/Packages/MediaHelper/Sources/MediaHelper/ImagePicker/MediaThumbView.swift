//
//  File.swift
//
//
//  Created by Yusuf Tekin on 11.03.2024.
//

import Localization
import PhotosUI
import SwiftUI

public struct VideoThumbImage: View {
    var url: URL?
    @State private var image: UIImage?

    public init(url: URL?) {
        self.url = url
    }

    public var body: some View {
        ZStack {
            if let image = image {
                Image(uiImage: image).resizable()
            }
        }.onAppear {
            makeThumbImage()
        }
    }

    func makeThumbImage() {
        guard image == nil else { return }
        guard let url = url else { return }
        #if canImport(PhotosUI)
            let asset = AVURLAsset(url: url, options: nil)
            let imgGenerator = AVAssetImageGenerator(asset: asset)
        
            imgGenerator.appliesPreferredTrackTransform = true
            imgGenerator.generateCGImagesAsynchronously(forTimes: [NSValue(time: CMTimeMake(value: 1, timescale: 1))], completionHandler: { _, cgImage, _, result, _  in
                guard let cgImage else { return }
                let thumbnail = UIImage(cgImage: cgImage)
                self.image = thumbnail
            })
        #endif
    }
}

public struct MediaThumbView: View {
    var item: MediaAsset
    var selectedMediaList: Binding<[MediaAsset]>
    var dragging: Binding<MediaAsset?>
    var isCover: Bool
    var isSound: Bool
    var didItemSelected: () -> Void
    var moreButtonTapped: () -> Void

    public init(item: MediaAsset, selectedMediaList: Binding<[MediaAsset]>, dragging: Binding<MediaAsset?>, isCover: Bool, isSound: Bool, didItemSelected: @escaping () -> Void, moreButtonTapped: @escaping () -> Void) {
        self.item = item
        self.selectedMediaList = selectedMediaList
        self.dragging = dragging
        self.isCover = isCover
        self.isSound = isSound
        self.didItemSelected = didItemSelected
        self.moreButtonTapped = moreButtonTapped
    }

    public var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            MediaView(item: item, videoShow: false)
                .ratio(1)
                .overlay {
                    ZStack {
                        HStack {
                            VStack(spacing: 0) {
                                if isCover {
                                    Text("Kapak")
                                        .zIndex(1)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 2)
                                        .background(RoundedRectangle(cornerRadius: 4).fill(Color.blue))
                                        .padding(8)
                                }
                                if isSound {
                                    Text("Ses")
                                        .zIndex(1)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 2)
                                        .background(RoundedRectangle(cornerRadius: 4).fill(Color.orange))
                                        .padding(8)
                                }
                                Spacer()
                            }
                            Spacer()
                        }
                    }
                    .overlay(content: {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(item.isUploaded ? Color.blue : Color.clear, lineWidth: 2)
                    })
                }
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white)
                )
                .clipShape(.rect(cornerRadius: 10))
                .contentShape(RoundedRectangle(cornerRadius: 10))
                .onTapGesture {
                    didItemSelected()
                }
                .onDrag {
                    dragging.wrappedValue = item
                    return NSItemProvider(object: item.identifier as NSString)
                }
                .onDrop(of: [UTType.text], delegate: DragRelocateDelegate(item: item, listData: selectedMediaList, current: dragging))

            Button {
                moreButtonTapped()
            } label: {
                Image(systemName: "ellipsis")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32, height: 32)
            }.buttonStyle(.plain)
                .zIndex(1)
        }
        .clipped()
    }
}
