//
//  CheckboxToggleStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 13.03.2025.
//

import SwiftUI

public struct CheckboxToggleStyle: ToggleStyle {
    public init() { }
    public func makeBody(configuration: Configuration) -> some View {
        Button(action: {
            configuration.isOn.toggle()
        }) {
            Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                .foregroundColor(configuration.isOn ? .blue : .gray)
                .accessibility(label: Text(configuration.isOn ? "Checked" : "Unchecked"))
                .imageScale(.medium)
        }
    }
}
