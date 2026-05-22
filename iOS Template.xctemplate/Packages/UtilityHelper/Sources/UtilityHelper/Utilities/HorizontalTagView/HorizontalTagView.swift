//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 6.05.2024.
//

import SwiftUI

public struct HorizontalTagView<T: Identifiable, Content: View>: View {
    var itemList: [T] = []
    @Binding var selectedItem: T?
    
    var spacing: CGFloat
    var selectedBackground: Color
    var selectedForeground: Color
    var background: Color
    var foreground: Color
    var borderColor: Color
    
    var content: (T) -> Content
    
    public init(
        itemList: [T],
        selectedItem: Binding<T?>,
        spacing: CGFloat = 8,
        selectedBackground: Color = Color.gray,
        selectedForeground: Color = Color.blue,
        background: Color = Color.clear,
        foreground: Color = Color.black,
        borderColor: Color = Color.gray.opacity(0.2),
        content: @escaping (T) -> Content
    ) {
        self.itemList = itemList
        self._selectedItem = selectedItem
        self.spacing = spacing
        self.selectedBackground = selectedBackground
        self.selectedForeground = selectedForeground
        self.background = background
        self.foreground = foreground
        self.borderColor = borderColor
        self.content = content
    }
    
    
    public var body: some View {
        ScrollViewReader { scrollViewProxy in
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: spacing) {
                    ForEach(itemList) { item in
                        button(item)
                            .id(item.id)
                    }
                }
                .padding(.horizontal, 16)
            }
            .background(GeometryReader { geometry in
                Color.clear.onAppear {
                    scrollViewProxy.scrollTo(selectedItem?.id, anchor: .center)
                }
                .onChange(of: selectedItem?.id) { id in
                    withAnimation {
                        scrollViewProxy.scrollTo(id, anchor: .center)
                    }
                }
                .preference(key: ViewOffsetKey.self, value: geometry.frame(in: .global).midX)
            })
        }
    }
    
    @ViewBuilder
    func button(_ item: T) -> some View {
        Button {
            selectedItem = item
        } label: {
            VStack {
                content(item)
            }
        }
        .foregroundColor(selectedItem?.id == item.id ? selectedForeground : foreground)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(selectedItem?.id == item.id ? selectedBackground: background)
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(selectedItem?.id == item.id ? Color.clear: borderColor)
                })
        )
        .padding(.vertical, 1)
        .buttonStyle(.plain)
    }
}
