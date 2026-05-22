//
//  File.swift
//
//
//  Created by Yusuf Tekin on 4.05.2024.
//

import SwiftUI

public struct ComposeView: View {
    @Binding public var messageText: String
    public var promt: Text
    
    public init(messageText: Binding<String>, promt: Text) {
        self._messageText = messageText
        self.promt = promt
    }
    
    public var body: some View {
        if #available(iOS 16, *) {
            TextField("", text: $messageText, prompt: promt, axis: .vertical)
                .submitLabel(.return)
                .multilineTextAlignment(.leading)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.sentences)
                .padding(12)
                .background(8)
                .padding(.leading, 8)
        } else {
            TextField("", text: $messageText, prompt: promt)
                .multilineTextAlignment(.leading)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.sentences)
        }
    }
}

public struct ComposeViewWithSendButton: ViewModifier {
    @Binding public var messageText: String
    public var sendButtonTap: (String) -> Void
    
    public func body(content: Content) -> some View {
        HStack(alignment: .bottom, spacing: 12) {
            content
            Button {
                if messageText.isEmpty {
                    return
                }
                sendButtonTap(messageText)
                messageText = ""
            } label: {
              Image(asset: .sendButtonIcon)
            }
        }
    }
}

public extension ComposeView {
    func addSendButton(_ sendButtonTap: @escaping (String) -> Void) -> some View {
        modifier(ComposeViewWithSendButton(messageText: $messageText, sendButtonTap: sendButtonTap))
    }
}
