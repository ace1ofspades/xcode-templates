//
//  File.swift
//  
//
//  Created by Eren Bayrak on 2024-02-18.
//

import Foundation
import SwiftUI

public extension Color {
    static func app(color: DesignSystem.Colors, tone: DesignSystem.ColorTone = .Base) -> Color {
        if tone == .Base {
            return Color(color.rawValue, bundle: .module)
        }
        return Color("\(color.rawValue)\(tone.rawValue)", bundle: .module)
    }
}
