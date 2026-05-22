//
//  SecondaryButtonStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

public struct SecondaryButtonStyle: ButtonStyleProtocol {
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

    public var disabledBackgroundColor: Color = .blue.opacity(0.2)
    public var disabledForegroundColor: Color = .white.opacity(0.2)
    public var disabledStrokeColor: Color = .red.opacity(0.2)

    public var loadingBackgroundColor: Color = .blue.opacity(0.2)
    public var loadingForegroundColor: Color = .white.opacity(0.2)
    public var loadingStrokeColor: Color = .red.opacity(0.2)

    public var normalBackgroundColor: Color = .blue
    public var normalForegroundColor: Color = .white
    public var normalStrokeColor: Color = .red

    public var highlightedBackgroundColor: Color = .black
    public var highlightedForegroundColor: Color = .white
    public var highlightedStrokeColor: Color = .red
}
