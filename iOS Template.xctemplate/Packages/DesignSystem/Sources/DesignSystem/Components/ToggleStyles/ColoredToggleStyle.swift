//
//  File.swift
//
//
//  Created by Yusuf Tekin on 15.07.2024.
//

import SwiftUI

public struct ColoredToggleStyle: ToggleStyle {
    var onColor: Color
    var offColor: Color
    var thumbColor: Color

    public init(
        onColor: Color = .Secondary.base,
        offColor: Color = .Secondary.dark,
        thumbColor: Color = .white
    ) {
        self.onColor = onColor
        self.offColor = offColor
        self.thumbColor = thumbColor
    }

    public func makeBody(configuration: Self.Configuration) -> some View {
        HStack {
            configuration.label
            Spacer()
            Button(action: { configuration.isOn.toggle() }) {
                RoundedRectangle(cornerRadius: 16, style: .circular)
                    .fill(configuration.isOn ? onColor : offColor)
                    .frame(width: 50, height: 29)
                    .overlay(
                        Circle()
                            .fill(thumbColor)
                            .shadow(radius: 1, x: 0, y: 1)
                            .padding(1.5)
                            .offset(x: configuration.isOn ? 10 : -10))
                    .animation(.easeInOut, value: Animation.easeInOut(duration: 0.1))
            }
        }
    }
}
