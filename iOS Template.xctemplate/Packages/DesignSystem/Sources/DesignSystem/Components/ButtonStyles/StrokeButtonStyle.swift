//
//  StrokeButtonStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

public struct StrokeButtonStyle: ButtonStyleProtocol {
    @Environment(\.isLoading) public var isLoading
    @Environment(\.isEnabled) public var isEnabled
    public var isFilled: Bool

    public var padding: EdgeInsets
    public var radius: CGFloat
    public var lineWidth: CGFloat = 1

    public init(
        padding: EdgeInsets = EdgeInsets(top: 12, leading: 12, bottom: 12, trailing: 12),
        radius: CGFloat = 8,
        filled: Bool = false
    ) {
        self.padding = padding
        self.radius = radius
        self.isFilled = filled
    }

    public var disabledBackgroundColor: Color = .clear
    public var disabledForegroundColor: Color = .Input.light
    public var disabledStrokeColor: Color = .Input.light

    public var loadingBackgroundColor: Color = .clear
    public var loadingForegroundColor: Color = .Input.light
    public var loadingStrokeColor: Color = .Input.light

    public var normalBackgroundColor: Color = .clear
    public var normalForegroundColor: Color = .Brand.blue
    public var normalStrokeColor: Color = .Brand.blue

    public var highlightedBackgroundColor: Color = .clear
    public var highlightedForegroundColor: Color = .Brand.blue.opacity(0.8)
    public var highlightedStrokeColor: Color = .Brand.blue.opacity(0.8)
}
