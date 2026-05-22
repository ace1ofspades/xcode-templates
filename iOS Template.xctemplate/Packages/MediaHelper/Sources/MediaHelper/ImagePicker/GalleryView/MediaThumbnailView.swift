//
//  File.swift
//
//
//  Created by Yusuf Tekin on 9.05.2024.
//

import SwiftUI

struct MediaThumbnailView: View {
    let mediaItem: MediaAsset

    var body: some View {
        ZStack {
            MediaView(item: mediaItem)
                .frame(width: 111, height: 75)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .transition(.scale(scale: 0.1, anchor: .center))
        }
        .frame(width: 111, height: 75)
    }
}
