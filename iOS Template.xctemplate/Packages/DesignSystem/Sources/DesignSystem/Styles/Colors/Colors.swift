//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-02-18.
//

import Foundation

public extension DesignSystem {
    enum Colors: String {
        case Gray = "Neutral"
        case Brand = "BrandColor"
        case Yellow = "YellowColor"
        case Error

        case Layout
        case Content = "ContentColor"
        case Default = "DefaultColor"
        case Primary = "PrimaryColor"
        case Secondary = "SecondaryColor"
        case Warning = "WarningColor"
        case Success = "SuccessColor"
        case Danger = "DangerColor"

        case Background = "BackgroundColor"
        case BackgroundSecondary = "BackgroundSecondaryColor"
        case Foreground = "ForegroundColor"
        case Divider = "DividerColor"
        case Focus = "FocusColor"
    }

    enum ColorTone: String {
        case t900 = "900"
        case t800 = "800"
        case t700 = "700"
        case t600 = "600"
        case t500 = "500"
        case t400 = "400"
        case t300 = "300"
        case t200 = "200"
        case t100 = "100"
        case t50 = "50"

        case Base
    }
}
