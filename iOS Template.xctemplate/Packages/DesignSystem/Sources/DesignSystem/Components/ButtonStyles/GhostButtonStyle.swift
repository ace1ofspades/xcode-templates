//
//  GhostButtonStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

public struct GhostButtonStyle: ButtonStyleProtocol {
    @Environment(\.isLoading) public var isLoading
    @Environment(\.isEnabled) public var isEnabled
    public var isFilled: Bool

    public var padding: EdgeInsets
    public var radius: CGFloat
    public var lineWidth: CGFloat = 1

    public init(
        padding: EdgeInsets = EdgeInsets(top: 4, leading: 8, bottom: 4, trailing: 8),
        radius: CGFloat = 4,
        filled: Bool = false
    ) {
        self.padding = padding
        self.radius = radius
        self.isFilled = filled
    }

    public var disabledBackgroundColor: Color = .clear
    public var disabledForegroundColor: Color = .gray.opacity(0.5)
    public var disabledStrokeColor: Color = .clear

    public var loadingBackgroundColor: Color = .clear
    public var loadingForegroundColor: Color = .gray.opacity(0.5)
    public var loadingStrokeColor: Color = .clear

    public var normalBackgroundColor: Color = .clear
    public var normalForegroundColor: Color = .black
    public var normalStrokeColor: Color = .clear

    public var highlightedBackgroundColor: Color = .gray.opacity(0.5)
    public var highlightedForegroundColor: Color = .black
    public var highlightedStrokeColor: Color = .clear
}
