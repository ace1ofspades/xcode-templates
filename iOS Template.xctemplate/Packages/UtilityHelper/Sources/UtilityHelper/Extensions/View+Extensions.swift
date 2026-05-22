//
//  File.swift
//
//
//  Created by Yusuf Tekin on 23.02.2024.
//

import SwiftUI

public extension View {
    func eraseToAnyView() -> AnyView {
        return AnyView(self)
    }
}

public extension View {
    func focusNextField<F: RawRepresentable>(_ field: FocusState<F?>.Binding) where F.RawValue == Int {
        guard let currentValue = field.wrappedValue else { return }
        let nextValue = currentValue.rawValue + 1
        if let newValue = F(rawValue: nextValue) {
            field.wrappedValue = newValue
        }
    }

    func focusNextField(_ field: FocusState<Int?>.Binding) {
        guard let currentValue = field.wrappedValue else { return }
        let nextValue = currentValue + 1
        field.wrappedValue = nextValue
    }
}


public extension View {
    /// A custom modifier to conditionally apply other modifiers.
    ///
    /// - Parameters:
    ///   - condition: A `Bool` that determines whether the transform should be applied.
    ///   - transform: A closure that takes the original view as an argument and returns a modified view.
    ///
    /// This extension allows conditional application of modifiers. If the condition is true,
    /// the transform is applied to the view. If the condition is false, the view remains unchanged.
    ///
    /// - Returns: A view that is either the original view or a modified version of the original view,
    /// depending on the value of the condition.
    @ViewBuilder func `if`<Content: View>(_ condition: Bool, @ViewBuilder transform: (Self) -> Content) -> some View {
        if condition {
            // If the condition is true, apply the transform to the view.
            transform(self)
        } else {
            // If the condition is false, return the original view unmodified.
            self
        }
    }
}

public extension Text {
    func suffix(
        _ value: String,
        font: Font = .system(size: 12),
        color: Color? = nil
    ) -> Text {
        let text = Text(value)
            .font(font)
            .color(color)

        return self + Text(" ") + text
    }

    func suffixEnd(
        _ value: String,
        font: Font = .system(size: 12),
        color: Color? = nil
    ) -> Text {
        let text = Text(value)
            .font(font)
            .color(color)

        return self + text
    }

    func color(_ color: Color?) -> Text {
        if color != nil {
            foregroundColor(color)
        } else {
            self
        }
    }
}

public extension Text {
    init(format: String, text: Text) {
        let regexPattern = "%@"
        let arr = format.components(separatedBy: regexPattern)
        if arr.count == 2 {
            let first = arr[0]
            let second = arr[1]
            self.init("\(first) \(text) \(second)")
        } else {
            self.init(format)
        }
    }
}

public extension View {
    @ViewBuilder func autoEdgePopover<Content: View>(
        isPresented: Binding<Bool>,
        attachmentAnchor: PopoverAttachmentAnchor = .rect(.bounds),
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        if #available(iOS 18, *) {
            popover(isPresented: isPresented, attachmentAnchor: attachmentAnchor, content: content)
        } else {
            popover(isPresented: isPresented, attachmentAnchor: attachmentAnchor, content: content)
        }
    }
}
