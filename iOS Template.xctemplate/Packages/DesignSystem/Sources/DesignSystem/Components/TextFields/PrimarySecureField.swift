//
//  PrimarySecureField.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import SwiftUI
import UtilityHelper
import Localization

public struct PrimarySecureField: View {
    @Binding var text: String
    var titleKey: LocalizedStringKey
    var prompt: Text?
    var maxLength: Int?
    @State private var isSecured: Bool = true

    @FocusState private var isFocused
    @State private var showError: Bool = false
    @State private var presentAlert: Bool = false
    var state: ValidationState?

    public init(_ titleKey: LocalizedStringKey, text: Binding<String>, prompt: Text? = nil, maxLength: Int? = nil, state: ValidationState? = nil) {
        _text = text
        self.titleKey = titleKey
        self.prompt = prompt
        self.maxLength = maxLength
        self.state = state
    }

    public var body: some View {
        HStack {
            if isSecured {
                SecureField(titleKey, text: $text, prompt: prompt)
                    .textFieldStyle(MaterialTextFieldStyle($text))
            } else {
                TextField(titleKey, text: $text, prompt: prompt)
                    .textFieldStyle(MaterialTextFieldStyle($text))
            }
        }
        .focused($isFocused)
        .overlay(alignment: .trailing) {
            RoundedRectangle(cornerRadius: 16)
                .stroke(isError ? Color(.systemRed) : Color.clear, lineWidth: 1)
                .overlay(alignment: .trailing) {
                    HStack(spacing: 0) {
                        Button {
                            isSecured.toggle()
                        } label: {
                            Image(systemName: isSecured ? "eye.slash" : "eye")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 24, height: 24)
                                .foregroundColor(.gray.opacity(0.3))
                                .padding(11)
                        }
                        if isError {
                            Button {
                                presentAlert = true
                            } label: {
                                Image(name: "info_diamond")
                                    .foregroundColor(Color(.systemRed))
                            }
                        }
                    }
                    .padding(.trailing, 6)
                }
        }
        .onChange(of: isFocused) { newValue in
            guard newValue == false else { return }
            withAnimation(.default.delay(0.1)) {
                showError = true
            }
        }
        .alert(isPresented: $presentAlert) {
            Alert(title: Text(Localization.Error.error), message: Text((state?.message).orEmpty))
        }
    }

    var isError: Bool {
        (state?.onError ?? false) && showError
    }
}
