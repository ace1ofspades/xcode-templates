//
//  File.swift
//
//
//  Created by Yusuf Tekin on 3.04.2024.
//

import Kingfisher
import SwiftUI

public struct MediaView: View {
    var item: MediaAsset?
    var videoShow: Bool
    var imageFill: Bool
    var processor: DownsamplingImageProcessor

    public init(
        item: MediaAsset? = nil,
        videoShow: Bool = false,
        imageFill: Bool = false,
        processor: DownsamplingImageProcessor = DownsamplingImageProcessor(size: CGSize(width: 1000, height: 1000))
    ) {
        self.item = item
        self.videoShow = videoShow
        self.imageFill = imageFill
        self.processor = processor
    }
    
    public init(
        id: String,
        url: URL?,
        videoShow: Bool = true,
        imageFill: Bool = false,
        processor: DownsamplingImageProcessor = DownsamplingImageProcessor(size: CGSize(width: 1000, height: 1000))
    ) {
        self.item = MediaAsset(id: id, source: .uploaded, url: url)
        self.videoShow = videoShow
        self.imageFill = imageFill
        self.processor = processor
    }

    public var body: some View {
        ZStack {
            if let item = item, item.type == .video {
                if videoShow && item.player != nil {
                    VideoPlayerView(player: item.player!)
                } else if let url = item.certainUrl {
                    VideoThumbImage(url: url)
                        .aspectRatio(contentMode: .fill)
                }
            } else {
                if videoShow, !imageFill {
                    ImageView(url: item?.certainUrl)
                } else {
                    ImageFillView(url: item?.certainUrl)
                }
            }
            if let item = item, item.mediaType != .image, !videoShow {
                Color.gray.opacity(0.2).blur(radius: 4)
                Image(systemName: "play.fill")
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.black.opacity(0.7))
                    .clipShape(Circle())
                    .padding()
            }
        }
    }
}
