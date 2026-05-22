//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 15.07.2024.
//

import Kingfisher
import SwiftUI
import UtilityHelper

public struct ImageFillView: View {
    var url: URL?
    var data: Data?
    var placeholder: Image?
    var padding: CGFloat
    var renderingMode: Image.TemplateRenderingMode?
    let processor: DownsamplingImageProcessor

    public init(
        url: URL? = nil,
        data: Data? = nil,
        placeholder: Image? = nil,
        padding: CGFloat = 12,
        renderingMode: Image.TemplateRenderingMode? = nil,
        size: CGSize = CGSize(width: 1000, height: 1000)
    ) {
        self.url = url
        self.placeholder = placeholder
        self.padding = padding
        self.renderingMode = renderingMode
        processor = DownsamplingImageProcessor(size: size)
    }

    public var body: some View {
        GeometryReader { geometry in
            if let data, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .renderingMode(renderingMode)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: geometry.size.width)
                    .frame(height: geometry.size.height)
            } else {
                KFImage(url)
                    .placeholder(placeholder)
                    .setProcessor(processor)
                    .loadDiskFileSynchronously()
                    .cacheOriginalImage()
                    .fade(duration: 0.25)
                    .renderingMode(renderingMode)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: geometry.size.width)
                    .frame(height: geometry.size.height)
            }
        }
    }

    @ViewBuilder
    func placeholder(_ progress: Progress) -> some View {
        if progress.isIndeterminate {
            if let placeholder = placeholder {
                Placeholder(icon: placeholder, renderingMode: renderingMode, padding: padding)
            }
        } else {
            CircularProgressView(value: progress.completedUnitCount, total: progress.totalUnitCount)
                .frame(width: 44, height: 44)
        }
    }

    struct Placeholder: View {
        var icon: Image
        var renderingMode: Image.TemplateRenderingMode?
        var padding: CGFloat = 12
        var body: some View {
            icon
                .renderingMode(renderingMode)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .padding(padding)
        }
    }
}

public extension ImageFillView {
    init(
        url: String?,
        placeholder: Image?,
        padding: CGFloat = 12,
        renderingMode: Image.TemplateRenderingMode? = nil,
        size: CGSize = CGSize(width: 1000, height: 1000)
    ) {
        var data: Data?
        let url = URL(string: url.orEmpty)
        if let url, url.scheme?.contains("data:image") == true {
            data = try? Data(contentsOf: url)
        }
        self.init(
            url: url,
            data: data,
            placeholder: placeholder,
            padding: padding,
            renderingMode: renderingMode,
            size: size
        )
    }
}
