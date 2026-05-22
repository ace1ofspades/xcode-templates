//
//  PrimaryTextField+Initialization.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import SwiftUI

public extension PrimaryTextField {
    init(_ titleKey: LocalizedStringKey, text: Binding<String>, prompt: Text? = nil, maxLength: Int? = nil) where F == DefaultFormatStyle {
        self.init(titleKey, text: text, prompt: prompt, maxLength: maxLength, format: nil)
    }

    init<S: StringProtocol>(_ title: S, text: Binding<String>, prompt: Text? = nil, maxLength: Int? = nil, format: F) {
        self.init(LocalizedStringKey(title.description), text: text, prompt: prompt, maxLength: maxLength, format: format)
    }

    init<S: StringProtocol>(_ title: S, text: Binding<String>, prompt: Text? = nil, maxLength: Int? = nil) where F == DefaultFormatStyle {
        self.init(LocalizedStringKey(title.description), text: text, prompt: prompt, maxLength: maxLength, format: nil)
    }
}
