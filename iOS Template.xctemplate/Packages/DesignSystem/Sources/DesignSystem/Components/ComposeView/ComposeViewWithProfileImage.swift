//
//  ComposeView.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 22.10.2024.
//

import SwiftUI
import MediaHelper

public struct ComposeViewWithProfileImage<T>: View {
    public typealias Action = (T, String) -> Void
    var item: T
    var profileImageUrl: URL?
    @State var message: String = ""
    var onTapSendComment: Action
    var onDisappear: Action

    public init(
        item: T,
        profileImageUrl: URL? = nil,
        onTapSendComment: @escaping Action,
        onDisappear: @escaping Action
    ) {
        self.item = item
        self.onTapSendComment = onTapSendComment
        self.onDisappear = onDisappear
    }

    public var body: some View {
        HStack {
            ProfileImage(url: profileImageUrl, width: 48)
                .clipShape(.circle)
            PrimaryTextField("Yorum Paylaş", text: $message)
                .submitLabel(.send)
                .onSubmit {
                    onTapSendComment(item, message)
                    message = ""
                }
        }
        .onDisappear {
            onDisappear(item, message)
        }
    }
}
