//
//  ValidationInputStateModifier.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import SwiftUI
import UtilityHelper

struct ValidationInputStateModifier: ViewModifier {
    @FocusState private var isFocused
    @State private var showError: Bool = false
    var state: ValidationState?

    func body(content: Content) -> some View {
        content
            .focused($isFocused)
            .foregroundColor(isError ? Color.Brand.red : Color(.label))
            .onChange(of: isFocused) { newValue in
                guard newValue == false else { return }
                withAnimation(.default.delay(0.1)) {
                    showError = true
                }
            }
    }

    var isError: Bool {
        (state?.onError ?? false) && showError
    }
}

public extension View {
    func inputState(_ state: ValidationState?) -> some View {
        modifier(ValidationInputStateModifier(state: state))
    }
}

import SwiftUI
import UtilityHelper

struct ValidationMaterialInputStateModifier: ViewModifier {
    @FocusState private var isFocused
    @State private var showError: Bool = false
    @State private var presentAlert: Bool = false
    var state: ValidationState?

    func body(content: Content) -> some View {
        content
            .focused($isFocused)
            .overlay(alignment: .trailing) {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isError ? Color(.systemRed) : Color.clear, lineWidth: 1)
                    .overlay(alignment: .trailing) {
                        if isError {
                            Button {
                                presentAlert = true
                            } label: {
                                Image(name: "info_diamond")
                                    .foregroundColor(Color(.systemRed))
                            }
                            .padding(.trailing, 6)
                        }
                    }
            }
            .onChange(of: isFocused) { newValue in
                guard newValue == false else { return }
                withAnimation(.default.delay(0.1)) {
                    showError = true
                }
            }
            .alert(isPresented: $presentAlert) {
                Alert(title: Text("Error"), message: Text((state?.message).orEmpty))
            }
    }

    var isError: Bool {
        (state?.onError ?? false) && showError
    }
}

public extension View {
    func materialInputState(_ state: ValidationState?) -> some View {
        modifier(ValidationMaterialInputStateModifier(state: state))
    }
}
