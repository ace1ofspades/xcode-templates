//
//  File.swift
//
//
//  Created by Yusuf Tekin on 21.02.2024.
//

import SwiftUI

public struct PrimaryButtonStyle: ButtonStyleProtocol {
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

    public var disabledBackgroundColor: Color = .Input.medium
    public var disabledForegroundColor: Color = .white
    public var disabledStrokeColor: Color = .clear

    public var loadingBackgroundColor: Color = .Input.medium
    public var loadingForegroundColor: Color = .white.opacity(0.2)
    public var loadingStrokeColor: Color = .clear

    public var normalBackgroundColor: Color = .Brand.blue
    public var normalForegroundColor: Color = .white
    public var normalStrokeColor: Color = .clear

    public var highlightedBackgroundColor: Color = .Brand.blue.opacity(0.8)
    public var highlightedForegroundColor: Color = .white
    public var highlightedStrokeColor: Color = .clear
}
