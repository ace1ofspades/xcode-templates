//
//  File.swift
//
//
//  Created by Yusuf Tekin on 29.04.2024.
//

import SwiftUI

public struct EmptyStateView: View {
    var icon: ImageAssets
    var title: String?
    var message: String

    public init(
        icon: ImageAssets = .eSim,
        title: String? = nil,
        message: String
    ) {
        self.icon = icon
        self.title = title
        self.message = message
    }

    public var body: some View {
        ZStack(alignment: .center) {
            VStack(spacing: 12) {
                Image(asset: icon).resizable().aspectRatio(contentMode: .fit).frame(width: 183, height: 179)
                if let title = title {
                    Text(title)
                        .font(.inter(24).weight(.bold))
                        .foregroundColor(Color.Brand.blue)

                    Text(message)
                        .font(.inter(18).weight(.medium))
                        .foregroundColor(Color.Brand.blue)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    Text(message)
                        .font(.inter(18).weight(.medium))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .padding(.top, 16)
        .padding(.bottom, 24)
    }
}
