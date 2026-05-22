//
//  File.swift
//
//
//  Created by Yusuf Tekin on 29.02.2024.
//

import SwiftUI

public struct ToolbarTitleView<Content: View>: View {
    let title: String?
    let titleColor: Color
    let leftImage: Content?
    let leftAction: (() -> Void)?
    let centerImage: Image?
    let centerAction: (() -> Void)?
    let rightImage: Image?
    let leftIconList: [BarButtonItem]
    let rightIconList: [BarButtonItem]

    public init(
        title: String? = nil,
        titleColor: Color = .Secondary.base,
        leftImage: Content?,
        leftAction: (() -> Void)? = nil,
        centerImage: Image? = nil,
        centerAction: (() -> Void)? = nil,
        rightImage: Image? = nil,
        leftIconList: [BarButtonItem] = [],
        rightIconList: [BarButtonItem] = []
    ) {
        self.title = title
        self.titleColor = titleColor
        self.leftImage = leftImage
        self.leftAction = leftAction
        self.centerImage = centerImage
        self.centerAction = centerAction
        self.rightImage = rightImage
        self.leftIconList = leftIconList
        self.rightIconList = rightIconList
    }
    
    public init(
        title: String? = nil,
        titleColor: Color = .Secondary.base,
        leftAction: (() -> Void)? = nil,
        centerImage: Image? = nil,
        centerAction: (() -> Void)? = nil,
        rightImage: Image? = nil,
        leftIconList: [BarButtonItem] = [],
        rightIconList: [BarButtonItem] = []
    ) where Content == EmptyView {
        self.init(
            title: title,
            titleColor: titleColor,
            leftImage: nil,
            leftAction: leftAction,
            centerImage: centerImage,
            centerAction: centerAction,
            rightImage: rightImage,
            leftIconList: leftIconList,
            rightIconList: rightIconList
        )
    }
    
    public init(
        title: String? = nil,
        titleColor: Color = .Secondary.base,
        @ViewBuilder leftView: @escaping () -> Content,
        leftAction: (() -> Void)? = nil,
        centerImage: Image? = nil,
        centerAction: (() -> Void)? = nil,
        rightImage: Image? = nil,
        leftIconList: [BarButtonItem] = [],
        rightIconList: [BarButtonItem] = []
    ) {
        self.init(
            title: title,
            titleColor: titleColor,
            leftImage: leftView(),
            leftAction: leftAction,
            centerImage: centerImage,
            centerAction: centerAction,
            rightImage: rightImage,
            leftIconList: leftIconList,
            rightIconList: rightIconList
        )
    }

    public var body: some View {
        Rectangle()
            .fill(Color.white)
            .overlay {
                ZStack {
                    HStack(spacing: 16) {
                        if let leftImage {
                            leftImage
                                .foregroundStyle(Color.blue)
                                .frame(height: 24)
                                .onTapGesture {
                                    leftAction?()
                                }
                        }
                        ForEach(leftIconList) { item in
                            item.image
                                .foregroundStyle(Color.blue)
                                .frame(height: 24)
                                .onTapGesture {
                                    item.action?()
                                }
                        }
                        
                        Spacer()
                        
                        if let centerImage {
                            centerImage
                                .foregroundStyle(Color.blue)
                                .frame(height: 24)
                                .onTapGesture {
                                    centerAction?()
                                }
                        }
                        
                        if let rightImage {
                            rightImage
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 8) {
                            ForEach(rightIconList) { item in
                                item.image
                                    .foregroundStyle(Color.blue)
                                    .frame(height: 24)
                                    .overlay(alignment: .topTrailing) {
                                        if item.badge == true {
                                            Spacer()
                                                .frame(width: 6, height: 6)
                                                .background(Color.error)
                                                .clipShape(.circle)
                                                .padding(2)
                                        }
                                    }
                                    .onTapGesture {
                                        item.action?()
                                    }
                            }
                        }
                    }
                    if let title {
                        Text(title)
                            .foregroundColor(titleColor)
                    }
                }
                .padding()
            }
            .frame(height: 44)
    }

    public struct BarButtonItem: Identifiable {
        public var id: String = UUID().uuidString
        var image: Image?
        var title: String?
        var badge: Bool?
        var action: (() -> Void)?

        public init(image: Image? = nil, title: String? = nil, badge: Bool? = nil, action: (() -> Void)? = nil) {
            self.image = image
            self.title = title
            self.badge = badge
            self.action = action
        }
    }
}
