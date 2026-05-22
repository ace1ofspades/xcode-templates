//
//  ButtonStyle+Extensions.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

extension ButtonStyle where Self == PrimaryButtonStyle {
    public static var primary: PrimaryButtonStyle { PrimaryButtonStyle() }
}

extension ButtonStyle where Self == SecondaryButtonStyle {
    public static var secondary: SecondaryButtonStyle { SecondaryButtonStyle() }
}

extension ButtonStyle where Self == GhostButtonStyle {
    public static var ghost: GhostButtonStyle { GhostButtonStyle() }
}

extension ButtonStyle where Self == StrokeButtonStyle {
    public static var stroke: StrokeButtonStyle { StrokeButtonStyle() }
}
