//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-03-03.
//

import SwiftUI

public struct PrimaryLoaderView: View {
    let color: Color

    public init(color: Color = Color.white) {
        self.color = color
    }

    public var body: some View {
        ProgressView()
            .progressViewStyle(CircularProgressViewStyle())
            .tint(color)
    }
}
