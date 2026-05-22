//
//
//  HeroComponentView.swift
//
//
//  Created by Yusuf Tekin on 2.04.2024.
//
//

import MediaHelper
import SwiftUI

// MARK: - HeroComponentView

public struct HeroView<ViewModel: HeroViewModel>: View {
    @ObservedObject var viewModel: ViewModel

    public init(viewModel: ViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        ZStack {
            content
                .isLoading(viewModel.isLoading)
        }
        .onAppear {
            viewModel.viewDidAppear()
        }
        .onDisappear {
            viewModel.viewDidDisappear()
        }
    }
}

extension HeroView {
    var loader: some View {
        ZStack(alignment: .center) {
            ProgressView()
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }

    var content: some View {
        ZStack {
            slider
        }
    }

    var slider: some View {
        VStack(spacing: 12) {
            TabView(selection: $viewModel.selectedTabIndex) {
                ForEach(viewModel.uiModel.sliderList.indices, id: \.hashValue) { index in
                    ImageFillView(url: viewModel.uiModel.sliderList[index].mobileImageUrl)
                        .tag(index)
                        .cornerRadius(24)
                        .padding(.trailing, 16)
                        .onTapGesture {
                            self.viewModel.didHeroTap(viewModel.uiModel.sliderList[index])
                        }
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            HStack(spacing: 8) {
                ForEach(viewModel.uiModel.sliderList.indices, id: \.hashValue) { index in
                    RoundedRectangle(cornerRadius: 4)
                        .fill(isHidden ? Color.clear : viewModel.selectedTabIndex == index ? Color.white : Color.gray)
                        .frame(width: 8, height: 8)
                        .animation(.linear(duration: 0.4), value: viewModel.selectedTabIndex)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 24)
            .padding(.horizontal, 16)
        }
    }

    var isHidden: Bool {
        viewModel.uiModel.sliderList.count == 1
    }
}
