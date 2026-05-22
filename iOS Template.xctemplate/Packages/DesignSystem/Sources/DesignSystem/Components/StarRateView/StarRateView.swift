//
//  File.swift
//
//
//  Created by Yusuf Tekin on 22.03.2024.
//

import SwiftUI

public struct StarRateView: View {
    var value: CGFloat
    var total: CGFloat
    var starWidth: CGFloat
    var spacing: CGFloat

    public init(value: CGFloat, total: CGFloat, starWidth: CGFloat = 8, spacing: CGFloat = 1) {
        self.value = value
        self.total = total
        self.starWidth = starWidth
        self.spacing = spacing
    }

    public var body: some View {
        ZStack {
            HStack(spacing: spacing) {
                ForEach(0..<5) { _ in
                    star
                }
            }
            .frame(width: calculatedWidth, height: starWidth)
            .overlay(alignment: .leading) {
                HStack(spacing: spacing) {
                    ForEach(0..<5) { _ in
                        star_fill
                    }
                }
                .mask(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 0)
                        .frame(width: calculatedWidth * calculaterProgress, height: starWidth)
                }
            }
        }
    }

    var calculaterProgress: CGFloat {
        value / total
    }

    var calculatedWidth: CGFloat {
        (starWidth * 5) + (spacing * 4)
    }

    var star: some View {
        Image(systemName: "star")
            .resizable()
            .frame(width: starWidth, height: starWidth)
            .foregroundColor(Color.gray)
    }

    var star_fill: some View {
        Image(systemName: "star.fill")
            .resizable()
            .frame(width: starWidth, height: starWidth)
            .foregroundColor(Color.Warning.base)
    }
}
