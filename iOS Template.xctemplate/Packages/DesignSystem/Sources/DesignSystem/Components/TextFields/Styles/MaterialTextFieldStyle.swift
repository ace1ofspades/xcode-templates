//
//  MaterialTextFieldStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import SwiftUI

public struct MaterialTextFieldStyle: TextFieldStyle {
    let icon: String?
    @Binding var text: String

    @FocusState private var isFocused: Bool

    public init(_ text: Binding<String>, icon: String? = nil) {
        _text = text
        self.icon = icon
    }

    public func _body(configuration: TextField<Self._Label>) -> some View {
        HStack {
            configuration
                .textFieldStyle(.plain)
                .focused($isFocused)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .contentShape(Rectangle())
                .onTapGesture {
                    isFocused = true
                }

            if let icon {
                Image(systemName: icon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 24, height: 24)
                    .foregroundColor(.gray.opacity(0.3))
                    .padding(9)
            }
        }
        .padding(.horizontal, 6)
        .backgroundStroke(
            16,
            strokeColor: isFocused ? Color.gray.opacity(0.3) : .clear,
            fillColor: Color.white
        )
        .animation(.easeInOut, value: text)
    }
}

public extension PrimaryTextField {
    func materialStyle(
        icon: String? = nil
    ) -> some View {
        textFieldStyle(MaterialTextFieldStyle($text, icon: icon))
    }
}
