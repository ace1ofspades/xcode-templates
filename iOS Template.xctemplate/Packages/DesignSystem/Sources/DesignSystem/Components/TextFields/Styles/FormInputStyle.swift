//
//  FormInputStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import SwiftUI

public struct FormInputStyle: TextFieldStyle {
    let icon: String?
    @Binding var text: String

    @FocusState private var isFocused: Bool

    public init(_ text: Binding<String>, icon: String? = nil) {
        _text = text
        self.icon = icon
    }

    public func _body(configuration: TextField<Self._Label>) -> some View {
        HStack(spacing: 8) {
            if let icon {
                Image(systemName: icon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16, height: 16)
                    .foregroundColor(.gray.opacity(0.3))
            }
            configuration
                .textFieldStyle(.plain)
                .focused($isFocused)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
        }
        .padding(.horizontal, 16)
        .contentShape(Rectangle())
        .onTapGesture {
            isFocused = true
        }
        .animation(.easeInOut, value: text)
    }
}

public extension PrimaryTextField {
    func formInputStyle(
        icon: String? = nil
    ) -> some View {
        textFieldStyle(FormInputStyle($text, icon: icon))
    }
}
