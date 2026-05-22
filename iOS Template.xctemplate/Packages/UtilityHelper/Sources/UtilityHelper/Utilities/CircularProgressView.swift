//
//  CircularProgressView.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

public struct CircularProgressView: View {
    @Binding var progress: Progress
    var lineWidth: CGFloat
    var showText: Bool

    public init(progress: Binding<Progress>, lineWidth: CGFloat = 1, showText: Bool = false) {
        _progress = progress
        self.lineWidth = lineWidth
        self.showText = showText
    }

    public init(value: Int64, total: Int64, lineWidth: CGFloat = 1, showText: Bool = false) {
        self.lineWidth = lineWidth
        self.showText = showText
        _progress = Binding(get: {
            let progress = Progress(totalUnitCount: total)
            progress.completedUnitCount = value
            return progress
        }, set: { _, _ in

        })
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(
                    Color.blue.opacity(0.1),
                    lineWidth: lineWidth
                )
            Circle()
                .trim(from: 1 - progress.fractionCompleted, to: 1)
                .stroke(
                    Color.blue,
                    style: StrokeStyle(
                        lineWidth: lineWidth,
                        lineCap: .round
                    )
                )
                .rotationEffect(.degrees(-90))
        }
        .overlay {
            if showText {
                Text(Int(progress.completedUnitCount).description)
            }
        }
    }
}
