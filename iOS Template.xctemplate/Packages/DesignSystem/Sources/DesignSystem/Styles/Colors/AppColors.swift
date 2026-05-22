//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-02-27.
//

import Foundation
import SwiftUI

public extension Color {
    struct Input {
        public static let light = Color("InputLight", bundle: .module)
        public static let medium = Color("InputMedium", bundle: .module)
    }

    struct Brand {
        public static let blue = Color("BrandBlue", bundle: .module)
        public static let red = Color("BrandRed", bundle: .module)
    }

    static let lightBlue = Color("LightBlue", bundle: .module)

    struct Primary {
        private static let color: DesignSystem.Colors = .Primary
        public static let light = app(color: color, tone: .t100)
        public static let lighter = app(color: color, tone: .t200)
        public static let base = app(color: color)
        public static let dark = app(color: color, tone: .t700)
        public static let darker = app(color: color, tone: .t900)
    }

    struct Secondary {
        private static let color: DesignSystem.Colors = .Secondary
        public static let light = app(color: color, tone: .t100)
        public static let lighter = app(color: color, tone: .t200)
        public static let base = app(color: color)
        public static let dark = app(color: color, tone: .t700)
        public static let darker = app(color: color, tone: .t900)
    }

    struct Default {
        private static let color: DesignSystem.Colors = .Default
        public static let light = app(color: color, tone: .t100)
        public static let lighter = app(color: color, tone: .t200)
        public static let base = app(color: color)
        public static let dark = app(color: color, tone: .t700)
        public static let darker = app(color: color, tone: .t900)
    }

    struct Content {
        private static let color: DesignSystem.Colors = .Content
        public static let light = app(color: color, tone: .t100)
        public static let lighter = app(color: color, tone: .t200)
        public static let dark = app(color: color, tone: .t300)
        public static let darker = app(color: color, tone: .t400)
    }

    struct Layout {
        public static let background = Color(.systemBackground)
        public static let backgroundSecondary = Color(.secondarySystemBackground)
        public static let foreground = Color(.label)
        public static let divider = Color(.separator)
        public static let focus = Color(.link)
    }

    struct Success {
        public static let light = Color(.systemGreen).opacity(0.25)
        public static let lighter = Color(.systemGreen).opacity(0.5)
        public static let base = Color(.systemGreen).opacity(1)
    }

    struct Warning {
        public static let light = Color(.systemYellow).opacity(0.25)
        public static let lighter = Color(.systemYellow).opacity(0.5)
        public static let base = Color(.systemYellow).opacity(1)
    }

    struct Danger {
        public static let light = Color(.systemRed).opacity(0.25)
        public static let lighter = Color(.systemRed).opacity(0.5)
        public static let base = Color(.systemRed).opacity(1)
    }

    struct Background {
        public static let light = Color(.systemBackground)
    }
}
