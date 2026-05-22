//
//  DatePickerPresentationModifier.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 20.09.2024.
//

import SwiftUI

struct DatePickerPresentationModifier: ViewModifier {
    func body(content: Content) -> some View {
        if #available(iOS 18.0, *) {
            content
                .presentationCompactAdaptation(horizontal: .popover, vertical: .popover)
        } else if #available(iOS 16.4, *) {
            content
                .presentationCompactAdaptation(.popover)
        } else if #available(iOS 16.0, *) {
            content
                .presentationDetents([.medium])
        } else {
            content
        }
    }
}

extension View {
    func datePickerPresentation() -> some View {
        modifier(DatePickerPresentationModifier())
    }
}
