//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 18.04.2024.
//

import SwiftUI

public struct WidthReader<Content: View>: View {
    var value: CGFloat = 0
    @State private var width: CGFloat = 0

    @ViewBuilder
    public var content: (_ width: CGFloat) -> Content
    
    public init(value: CGFloat, content: @escaping (_: CGFloat) -> Content) {
        self.value = value
        self.content = content
    }

    public var body: some View {
        VStack(spacing: 0) {
            Color.clear
                .frame(maxWidth: .infinity)
                .frame(height: 0)
                .background(
                    GeometryReader { geo in
                        Color.clear
                            .preference(key: WidthPreferenceKey.self, value: geo.size.width)
                    }
                    .frame(height: 0)
                )
                .onPreferenceChange(WidthPreferenceKey.self, perform: { value in
                    if value > self.value {
                        width = value - self.value
                    }else {
                        width = 0
                    }
                })
            content(width)
        }
        .frame(maxWidth: .infinity)
    }
}

public struct WidthPreferenceKey: PreferenceKey {
    public static var defaultValue: CGFloat = 0
    public static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}
