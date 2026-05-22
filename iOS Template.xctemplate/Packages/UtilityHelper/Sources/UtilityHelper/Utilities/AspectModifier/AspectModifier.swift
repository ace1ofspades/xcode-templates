//
//  File.swift
//
//
//  Created by Yusuf Tekin on 1.04.2024.
//

import SwiftUI

public struct AspectModifier: ViewModifier {
    var ratio: Double
    var contentMode: ContentMode
    public func body(content: Content) -> some View {
        GeometryReader { geometry in
            content
                .frame(width: geometry.size.width, height: geometry.size.height)
        }
        .aspectRatio(ratio, contentMode: contentMode)
    }
}

public extension View {
    func ratio(_ ratio: Double = 1, contentType: ContentMode = .fit) -> some View {
        modifier(AspectModifier(ratio: ratio, contentMode: contentType))
    }
}
