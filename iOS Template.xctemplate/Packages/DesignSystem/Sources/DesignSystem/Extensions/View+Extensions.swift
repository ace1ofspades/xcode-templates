//
//  View+Extensions.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

public extension View {
    func background<T: View>(_ radius: CGFloat = 4, strokeColor: Color = .Default.light, lineWidth: CGFloat = 1) -> T {
        background(RoundedRectangle(cornerRadius: radius)
            .stroke(strokeColor, lineWidth: lineWidth)) as! T
    }

    func background(_ radius: CGFloat = 4, strokeColor: Color = .Default.light, lineWidth: CGFloat = 1) -> some View {
        background(RoundedRectangle(cornerRadius: radius)
            .stroke(strokeColor, lineWidth: lineWidth))
    }

    func backgroundStroke(_ radius: CGFloat = 4, strokeColor: Color = .Default.light, fillColor: Color = .Layout.background, lineWidth: CGFloat = 1) -> some View {
        background(RoundedRectangle(cornerRadius: radius)
            .fill(fillColor)
            .overlay {
                RoundedRectangle(cornerRadius: radius)
                    .stroke(strokeColor, lineWidth: lineWidth)
            })
    }

    func backgroundFill(_ radius: CGFloat = 4, fillColor: Color = .Layout.background, lineWidth: CGFloat = 1) -> some View {
        background(RoundedRectangle(cornerRadius: radius)
            .fill(fillColor))
    }

    func backgroundCircle(strokeColor: Color = .Default.light, fillColor: Color = .Layout.background, lineWidth: CGFloat = 1) -> some View {
        background(
            Circle()
                .fill(fillColor)
                .overlay {
                    Circle()
                        .stroke(strokeColor, lineWidth: lineWidth)
                }
        )
    }

    func backgroundCapsule(strokeColor: Color = .Default.light, fillColor: Color = .Layout.background, lineWidth: CGFloat = 1) -> some View {
        background(
            Capsule()
                .fill(fillColor)
                .overlay {
                    Capsule()
                        .stroke(strokeColor, lineWidth: lineWidth)
                }
        )
    }
}
