//
//  File 2.swift
//
//
//  Created by Yusuf Tekin on 26.02.2024.
//

import SwiftUI

public struct TextView<Content: View>: UIViewRepresentable {
    @Binding var text: String
    var isFocused: Binding<Bool>?
    var placeholder: String?

    var placeholderColor: Color
    var textColor: Color

    var font: UIFont
    var insetX: CGFloat
    var insetY: CGFloat

    var maximumCharacter: Int
    var inputAccessoryView: (() -> Content)?

    public init(
        text: Binding<String>,
        isFocused: Binding<Bool>? = nil,
        placeholder: String? = nil,
        placeholderColor: Color = .Default.base,
        textColor: Color = .Layout.foreground,
        font: UIFont = .inter(14),
        insetX: CGFloat = 16,
        insetY: CGFloat = 10,
        maximumCharacter: Int = 0,
        inputAccessoryView: (() -> Content)? = nil
    ) {
        _text = text
        self.isFocused = isFocused
        self.placeholder = placeholder
        self.placeholderColor = placeholderColor
        self.textColor = textColor
        self.font = font
        self.insetX = insetX
        self.insetY = insetY
        self.maximumCharacter = maximumCharacter
        self.inputAccessoryView = inputAccessoryView
    }

    public init(
        text: Binding<String>,
        isFocused: Binding<Bool>? = nil,
        placeholder: String? = nil,
        placeholderColor: Color = .Default.base,
        textColor: Color = .Layout.foreground,
        font: UIFont = .inter(14),
        insetX: CGFloat = 16,
        insetY: CGFloat = 10,
        maximumCharacter: Int = 0
    ) where Content == Text {
        self.init(
            text: text,
            isFocused: isFocused,
            placeholder: placeholder,
            placeholderColor: placeholderColor,
            textColor: textColor,
            font: font,
            insetX: insetX,
            insetY: insetY,
            maximumCharacter: maximumCharacter,
            inputAccessoryView: nil
        )
    }

    public func makeUIView(context: Context) -> UITextView {
        let textView = PlaceholderTextView()
        textView.delegate = context.coordinator
        textView.isScrollEnabled = true
        textView.isEditable = true
        textView.isUserInteractionEnabled = true
        textView.font = font
        textView.text = text
        textView.textColor = UIColor(textColor)
        textView.maxCharacterCount = maximumCharacter
        textView.placeholderColor = UIColor(placeholderColor)
        textView.insetX = insetX - textView.textContainer.lineFragmentPadding
        textView.insetY = insetY - textView.textContainer.lineFragmentPadding
        textView.placeholder = placeholder
        if let inputAccessoryView = inputAccessoryView {
            let view = UIHostingController(rootView: inputAccessoryView()).view
            view?.frame.size.height = 52
            textView.inputAccessoryView = view
        }
        return textView
    }

    public func updateUIView(_ uiView: UITextView, context: Context) {
        uiView.text = text
        if isFocused?.wrappedValue == true {
            uiView.becomeFirstResponder()
        } else {
            uiView.resignFirstResponder()
        }
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(text: $text, isFocused: isFocused)
    }

    public class Coordinator: NSObject, UITextViewDelegate {
        var text: Binding<String>
        var isFocused: Binding<Bool>?

        init(text: Binding<String>, isFocused: Binding<Bool>?) {
            self.text = text
            self.isFocused = isFocused
        }

        @MainActor
        public func textViewDidBeginEditing(_ textView: UITextView) {
            DispatchQueue.main.async {
                if self.isFocused?.wrappedValue == false {
                    self.isFocused?.wrappedValue = true
                }
            }
        }

        @MainActor
        public func textViewDidEndEditing(_ textView: UITextView) {
            DispatchQueue.main.async {
                if self.isFocused?.wrappedValue == true {
                    self.isFocused?.wrappedValue = false
                }
            }
        }

        public func textViewDidChange(_ textView: UITextView) {
            DispatchQueue.main.async {
                self.text.wrappedValue = textView.text
            }
        }
    }
}
