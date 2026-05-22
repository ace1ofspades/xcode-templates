//
//  LoaderExtension.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.03.2025.
//

import SwiftUI

public struct Loader: View {
    @Environment(\.isLoading) var isLoading: Bool

    public init() { }

    public var body: some View {
        if isLoading {
            ZStack(alignment: .center) {
                ProgressView()
            }
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .background(.white)
            .transition(.opacity)
        }
    }
}
