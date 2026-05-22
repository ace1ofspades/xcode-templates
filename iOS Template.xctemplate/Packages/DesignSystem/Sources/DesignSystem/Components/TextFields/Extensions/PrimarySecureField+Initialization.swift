//
//  PrimarySecureField+Initialization.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import SwiftUI
import UtilityHelper

public extension PrimarySecureField {
    init<S: StringProtocol>(_ title: S, text: Binding<String>, prompt: Text? = nil, maxLength: Int? = nil, state: ValidationState? = nil) {
        self.init(LocalizedStringKey(title.description), text: text, prompt: prompt, maxLength: maxLength, state: state)
    }
}
