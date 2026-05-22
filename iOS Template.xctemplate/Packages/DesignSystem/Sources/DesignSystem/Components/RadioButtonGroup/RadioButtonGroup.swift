//
//  File.swift
//
//
//  Created by Yusuf Tekin on 29.02.2024.
//

import SwiftUI

public struct RadioButtonGroup<T: Hashable, Content: View, Background: View>: View {
    public typealias TextCallback = (_ item: T) -> String
    public typealias ContentCallback = (Bool, _ item: T) -> Content
    public typealias BackgroundCallback = (() -> Background)?
    let items: [T]
    @Binding var selectedItem: T
    var selectedTextColor: Color
    var text: TextCallback
    var description: TextCallback?
    let wrapInView: Bool

    @ViewBuilder
    var extraContent: ContentCallback

    var background: Background?

    public init(
        items: [T],
        selectedItem: Binding<T>,
        selectedTextColor: Color = .Layout.foreground,
        background: Background?,
        text: @escaping TextCallback,
        description: TextCallback? = nil,
        wrapInView: Bool = true,
        @ViewBuilder extraContent: @escaping ContentCallback
    ) {
        self.items = items
        self._selectedItem = selectedItem
        self.selectedTextColor = selectedTextColor
        self.text = text
        self.description = description
        self.wrapInView = wrapInView
        self.extraContent = extraContent
        self.background = background
    }

    public var body: some View {
        ForEach(items, id: \.hashValue) { item in
            VStack() {
                if wrapInView {
                    HStack(spacing: 0) {
                        Text("").frame(maxWidth: 0)
                        RadioButton(item: item, selectedItem: $selectedItem, text: text, description: description, selectedTextColor: selectedTextColor)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 20)
                    }
                    .background(background)
                } else {
                    RadioButton(item: item, selectedItem: $selectedItem, text: text, description: description, selectedTextColor: selectedTextColor)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(background)
                }
                extraContent(selectedItem == item, item)
            }
            if description != nil, items.last != item {
                Divider()
            }
        }
        .listRowInsets(EdgeInsets())
    }
}

public extension RadioButtonGroup where Background == RoundedRectangle {
    init(
        items: [T],
        selectedItem: Binding<T>,
        selectedTextColor: Color = .Layout.foreground,
        text: @escaping TextCallback,
        description: TextCallback? = nil,
        wrapInView: Bool = true,
        @ViewBuilder extraContent: @escaping ContentCallback
    ) where Background == RoundedRectangle {
        self.init(
            items: items,
            selectedItem: selectedItem,
            selectedTextColor: selectedTextColor,
            background: nil,
            text: text,
            description: description,
            wrapInView: wrapInView,
            extraContent: extraContent
        )
    }
}

public extension RadioButtonGroup where Content == EmptyView {
    init(
        items: [T],
        selectedItem: Binding<T>,
        selectedTextColor: Color = .Layout.foreground,
        background: Background,
        text: @escaping TextCallback,
        description: TextCallback? = nil,
        wrapInView: Bool = true
    ) {
        self.init(
            items: items,
            selectedItem: selectedItem,
            selectedTextColor: selectedTextColor,
            background: background,
            text: text,
            description: description,
            wrapInView: wrapInView,
            extraContent: { _, _ in EmptyView() }
        )
    }
}

public extension RadioButtonGroup where Content == EmptyView, Background == RoundedRectangle {
    init(
        items: [T],
        selectedItem: Binding<T>,
        selectedTextColor: Color = .Layout.foreground,
        text: @escaping TextCallback,
        description: TextCallback? = nil,
        wrapInView: Bool = true
    ) {
        self.init(
            items: items,
            selectedItem: selectedItem,
            selectedTextColor: selectedTextColor,
            background: nil,
            text: text,
            description: description,
            wrapInView: wrapInView,
            extraContent: { _, _ in EmptyView() }
        )
    }
}
