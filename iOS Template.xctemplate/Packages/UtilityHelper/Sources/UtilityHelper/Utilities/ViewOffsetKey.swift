//
//  ViewOffsetKey.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

public struct ViewOffsetKey: PreferenceKey {
    public static let defaultValue: CGFloat = 0
    public static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}
