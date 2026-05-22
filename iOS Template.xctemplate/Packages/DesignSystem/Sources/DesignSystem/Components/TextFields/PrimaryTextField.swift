//
//  PrimaryTextField.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import SwiftUI
import UtilityHelper

public struct PrimaryTextField<F: FormatStyle>: View where F.FormatInput == String, F.FormatOutput == String {
    @Binding var text: String
    var titleKey: LocalizedStringKey
    var prompt: Text?
    var maxLength: Int?
    var format: F?

    public init(_ titleKey: LocalizedStringKey, text: Binding<String>, prompt: Text? = nil, maxLength: Int? = nil, format: F?) {
        _text = text
        self.titleKey = titleKey
        self.prompt = prompt
        self.maxLength = maxLength
        self.format = format
    }

    public var body: some View {
        TextField(titleKey, text: $text, prompt: prompt)
            .onChange(of: text) { newValue in
                let formatted = format?.format(newValue)
                if let formatted = formatted {
                    text = formatted
                }

                if let maxLength, text.count > maxLength {
                    text = String(text.prefix(maxLength))
                }
            }
            .onAppear {
                let formatted = format?.format(text)
                if let formatted = formatted {
                    text = formatted
                }
            }
    }
}
