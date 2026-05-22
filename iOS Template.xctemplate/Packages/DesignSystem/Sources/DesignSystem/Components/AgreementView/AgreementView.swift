//
//  AgreementView.swift
//  sadecemotor
//
//  Created by Eren Bayrak on 2024-03-04.
//  Copyright © 2024 SadeceMotor. All rights reserved.
//

import SwiftUI

public struct AgreementView<Content: View>: View {
    public typealias Label = () -> Content
    var text: String?
    var label: Label?
    var alignment: VerticalAlignment
    @Binding var isChecked: Bool

    public init(
        alignment: VerticalAlignment = .center,
        isChecked: Binding<Bool>,
        label: Label? = nil
    ) {
        self.alignment = alignment
        self.label = label
        self._isChecked = isChecked
    }

    public init(
        alignment: VerticalAlignment = .center,
        text: String,
        isChecked: Binding<Bool>
    ) where Content == EmptyView {
        self.alignment = alignment
        self.text = text
        self._isChecked = isChecked
    }

    public var body: some View {
        HStack(alignment: alignment) {
            Button(action: {
                isChecked.toggle()
            }) {
                Image(systemName: isChecked ? "checkmark.square.fill" : "square.fill")
                    .resizable()
                    .renderingMode(.template)
                    .foregroundColor(isChecked ? Color.Secondary.dark : Color.Default.light)
            }
            .buttonStyle(.plain)
            .frame(width: 20, height: 20)
            if let label = label {
                label()
            } else if let text = text {
                Text(text)
                    .font(.inter(14).weight(.bold))
                    .foregroundColor(Color.Default.base)
            }
            Spacer()
        }
    }
}

struct AgreementView_Preview: PreviewProvider {
    static var previews: some View {
        AgreementView(text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Morbi porta ex non nunc faucibus, maximus.", isChecked: .constant(false))
    }
}
