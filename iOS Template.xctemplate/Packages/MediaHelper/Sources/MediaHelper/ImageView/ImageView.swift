//
//  File 2.swift
//
//
//  Created by Yusuf Tekin on 16.04.2024.
//

import Kingfisher
import SwiftUI
import UtilityHelper

public struct ImageView: View {
    var url: URL?
    var data: Data?
    var placeholder: Image?
    var padding: CGFloat
    var renderingMode: Image.TemplateRenderingMode?
    let processor: DownsamplingImageProcessor
    let placeholderSize: CGSize?

    public init(
        url: URL? = nil,
        data: Data? = nil,
        placeholder: Image? = nil,
        padding: CGFloat = 12,
        renderingMode: Image.TemplateRenderingMode? = nil,
        size: CGSize = CGSize(width: 1000, height: 1000),
        placeholderSize: CGSize? = nil
    ) {
        self.url = url
        self.data = data
        self.placeholder = placeholder
        self.padding = padding
        self.renderingMode = renderingMode
        self.placeholderSize = placeholderSize
        processor = DownsamplingImageProcessor(size: size)
    }

    public var body: some View {
        if let data, let image = UIImage(data: data) {
            Image(uiImage: image)
                .renderingMode(renderingMode)
                .resizable()
                .aspectRatio(contentMode: .fit)
        } else {
            KFImage(url)
                .placeholder(placeholder)
                .setProcessor(processor)
                .loadDiskFileSynchronously()
                .cacheOriginalImage()
                .fade(duration: 0.25)
                .renderingMode(renderingMode)
                .resizable()
                .aspectRatio(contentMode: .fit)
        }
    }

    @ViewBuilder
    func placeholder(_ progress: Progress) -> some View {
        if let placeholder, progress.isIndeterminate {
            Placeholder(icon: placeholder, renderingMode: renderingMode, padding: padding, size: placeholderSize)
        } else {
            CircularProgressView(value: progress.completedUnitCount, total: progress.totalUnitCount)
                .frame(width: 44, height: 44)
        }
    }

    struct Placeholder: View {
        var icon: Image
        var renderingMode: Image.TemplateRenderingMode?
        var padding: CGFloat = 12
        var size: CGSize? = nil
        var body: some View {
            icon
                .renderingMode(renderingMode)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .if(size != nil) { content in
                    content.frame(width: size!.width, height: size!.height)
                }
                .padding(padding)
        }
    }
}

public extension ImageView {
    init(
        url: String?,
        placeholder: Image? = nil,
        padding: CGFloat = 12,
        renderingMode: Image.TemplateRenderingMode? = nil,
        size: CGSize = CGSize(width: 1000, height: 1000),
        placeholderSize: CGSize? = nil
    ) {
        var data: Data?
        let url = URL(string: url.orEmpty)
        if let url, url.scheme == "data" {
            data = try? Data(contentsOf: url)
        }
        self.init(
            url: url,
            data: data,
            placeholder: placeholder,
            padding: padding,
            renderingMode: renderingMode,
            size: size,
            placeholderSize: placeholderSize
        )
    }
}
