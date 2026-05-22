//
//  File.swift
//
//
//  Created by Yusuf Tekin on 9.05.2024.
//

import AVKit
import Localization
import Photos
import SwiftUI
import UtilityHelper

public struct SMMediaGalleryView<ViewModel: DefaultSMMediaGalleryViewModel>: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: ViewModel

    public init(
        mediaItems: [MediaAsset],
        selectedIndex: Int,
        canDownload: Bool = false,
        showGallery: Bool = true,
        downloadCompletion: @escaping (Bool) -> Void = { _ in }
    ) where ViewModel: DefaultSMMediaGalleryViewModel {
        viewModel = DefaultSMMediaGalleryViewModel(
            selectedIndex: selectedIndex,
            canDownload: canDownload,
            showGallery: showGallery,
            downloadCompletion: downloadCompletion,
            mediaItems: mediaItems
        ) as! ViewModel
    }

    public var body: some View {
        ZStack {
            VStack {
                HStack {
                    if viewModel.canDownload == true {
                        Button {
                            viewModel.onDownloadTap()
                        } label: {
                            Image(systemName: "download.circle")
                                .resizable()
                                .renderingMode(.template)
                                .aspectRatio(contentMode: .fit)
                                .foregroundColor(.white)
                                .frame(width: 32, height: 32)
                        }
                    } else {
                        Spacer()
                    }

                    Spacer()
                    closeButton
                }
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity)
                VStack(spacing: 2) {
                    tabView
                    if viewModel.showGallery {
                        galleryView
                    }
                }
            }
            .frame(maxHeight: .infinity)
            .disabled(viewModel.isLoading)
            .isLoading(viewModel.isLoading)
        }
        .frame(maxHeight: .infinity)
        .animation(.spring, value: Animation.spring())
    }

    var closeButton: some View {
        VStack(alignment: .trailing, content: {
            Button {
                dismiss()
            } label: {
                HStack(spacing: 0) {
                    Text(Localization.close)
                    Image(systemName: "xmark")
                        .resizable()
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(.white)
                        .frame(width: 24, height: 24)
                }
            }
        })
        .zIndex(1)
    }

    var tabView: some View {
        TabView(selection: $viewModel.selectedIndex) {
            ForEach(viewModel.mediaItems.indices, id: \.hashValue) { index in
                ZStack {
                    MediaView(item: viewModel.mediaItems[index], videoShow: true)
                }
                .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
    }

    var galleryView: some View {
        ScrollViewReader { scrollViewProxy in
            ScrollView(.horizontal) {
                HStack(spacing: 20) {
                    ForEach(viewModel.mediaItems.indices, id: \.hashValue) { index in
                        MediaThumbnailView(mediaItem: viewModel.mediaItems[index])
                            .onTapGesture {
                                withAnimation {
                                    viewModel.selectedIndex = index
                                }
                            }
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(viewModel.selectedIndex == index ? Color.black : Color.clear, lineWidth: 2))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .shadow(radius: 4)
                            .id(index)
                    }
                }
                .padding(.horizontal, 16)
            }
            .background(GeometryReader { geometry in
                Color.clear.onAppear {
                    scrollViewProxy.scrollTo(viewModel.selectedIndex, anchor: .center)
                }
                .onChange(of: viewModel.selectedIndex) { _ in
                    withAnimation {
                        scrollViewProxy.scrollTo(viewModel.selectedIndex, anchor: .center)
                    }
                }
                .preference(key: ViewOffsetKey.self, value: geometry.frame(in: .global).midX)
            })
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 12)
        .padding(.bottom, 0)
    }
}
