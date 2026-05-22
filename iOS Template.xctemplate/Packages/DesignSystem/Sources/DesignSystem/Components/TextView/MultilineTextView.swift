//
//  File.swift
//
//
//  Created by Yusuf Tekin on 26.02.2024.
//

import SwiftUI
import UtilityHelper

public struct MultilineTextView: View {
    var title: String
    var titleColor: Color
    var required: Bool
    var text: Binding<String>
    var placeholder: String?
    var maximumCharacter: Int = 0
    var inputHieght: CGFloat
    var state: ValidationState?

    public init(
        title: String,
        titleColor: Color = .Layout.foreground,
        required: Bool = false,
        text: Binding<String>,
        placeholder: String? = nil,
        state: ValidationState? = nil,
        maximumCharacter: Int = 0,
        inputHieght: CGFloat = 200
    ) {
        self.title = title
        self.titleColor = titleColor
        self.required = required
        self.text = text
        self.placeholder = placeholder
        self.state = state
        self.maximumCharacter = maximumCharacter
        self.inputHieght = inputHieght
    }

    @State private var isFocused: Bool = false

    private var borderColor: Color {
        isFocused ? .Secondary.base : state?.onError == true ? .error : .Default.light
    }

    public var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: 4) {
                Text(title)
                    .foregroundColor(titleColor)
                if required {
                    Text("*")
                        .foregroundColor(.error)
                }
            }
            ZStack(alignment: .bottomTrailing) {
                TextView(text: text, isFocused: $isFocused, placeholder: placeholder, maximumCharacter: maximumCharacter)
                    .frame(maxWidth: .infinity)
                    .frame(height: inputHieght)
                    .foregroundColor(.red)
                    .overlay(content: {
                        RoundedRectangle(cornerRadius: 4).stroke(borderColor, lineWidth: 1)
                    })
                if maximumCharacter != 0 {
                    Text("\(count)/\(maximumCharacter)")
                        .foregroundColor(count == maximumCharacter ? .error : .Default.base)
                        .padding(.trailing, 8)
                        .padding(.bottom, 8)
                        .zIndex(1)
                }
            }

            if let state = state {
                messageText(state: state)
            }
        }
    }

    var count: Int {
        if text.wrappedValue.count > maximumCharacter {
            return maximumCharacter
        }
        return text.wrappedValue.count
    }

    @ViewBuilder
    func messageText(state: ValidationState) -> some View {
        if let message = state.message {
            HStack(spacing: 8) {
                Image(systemName: state.iconName)
                    .foregroundColor(state.color)
                    .frame(width: 24, height: 24)
                Text(message)
                    .foregroundColor(state.color)
            }
        }
    }
}

struct MultilineTextView_Preview: PreviewProvider {
    static var previews: some View {
        @State var text = ""
        return MultilineTextView(
            title: "İlan Açıklaması",
            text: $text,
            placeholder: "Aracın ek özellikleri, satış ile ilgili özel şartlar ve durumlarla ilgili bilgileri bu alana yazabilirsiniz. Stil ve renk seçimini yukarıdaki alandan yapabilirsin."
        )
        .padding(16)
    }
}
