//
//  File.swift
//
//
//  Created by Yusuf Tekin on 16.04.2024.
//

import Kingfisher
import SwiftUI
import UtilityHelper

public struct ProfileImage: View {
    let url: URL?
    let placeholder: Image
    let processor: DownsamplingImageProcessor
    let width: CGFloat

    public init(
        url: URL? = nil,
        placeholder: Image = Image(systemName: "person.circle.fill"),
        width: CGFloat = 40
    ) {
        self.url = url
        self.placeholder = placeholder
        self.width = width
        processor = DownsamplingImageProcessor(size: CGSize(width: width * 4, height: width * 4))
    }

    public init(
        url: String?,
        placeholder: Image,
        width: CGFloat = 40
    ) {
        self.url = url?.url
        self.placeholder = placeholder
        self.width = width
        processor = DownsamplingImageProcessor(size: CGSize(width: width * 4, height: width * 4))
    }

    public var body: some View {
        KFImage(url)
            .placeholder(placeholder)
            .setProcessor(processor)
            .loadDiskFileSynchronously()
            .cacheOriginalImage()
            .fade(duration: 0.25)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: width, height: width)
    }

    @ViewBuilder
    func placeholder(_ progress: Progress) -> some View {
        if progress.isIndeterminate {
            Placeholder(icon: placeholder)
        } else {
            CircularProgressView(value: progress.completedUnitCount, total: progress.totalUnitCount)
        }
    }

    struct Placeholder: View {
        var icon: Image
        var padding: CGFloat = 4
        var body: some View {
            icon
                .resizable()
                .aspectRatio(contentMode: .fit)
                .padding(padding)
        }
    }
}
