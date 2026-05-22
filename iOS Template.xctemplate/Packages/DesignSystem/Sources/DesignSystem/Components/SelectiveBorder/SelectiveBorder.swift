//
//  SelectiveBorder.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 15.03.2025.
//

import SwiftUI

public enum BorderSide {
    case top, bottom, left, right
}

struct SelectiveBorder: ViewModifier {
    let sides: [BorderSide]
    let color: Color
    let lineWidth: CGFloat

    func body(content: Content) -> some View {
        content
            .overlay(
                VStack(spacing: 0) {
                    // Üst kenar
                    if sides.contains(.top) {
                        Rectangle()
                            .frame(height: lineWidth)
                            .foregroundColor(color)
                    }

                    Spacer()

                    // Alt kenar
                    if sides.contains(.bottom) {
                        Rectangle()
                            .frame(height: lineWidth)
                            .foregroundColor(color)
                    }
                }
            )
            .overlay(
                HStack(spacing: 0) {
                    // Sol kenar
                    if sides.contains(.left) {
                        Rectangle()
                            .frame(width: lineWidth)
                            .foregroundColor(color)
                    }

                    Spacer()

                    // Sağ kenar
                    if sides.contains(.right) {
                        Rectangle()
                            .frame(width: lineWidth)
                            .foregroundColor(color)
                    }
                }
            )
    }
}

public extension View {
    /// İstediğiniz kenarlara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - sides: Çizgi eklenecek kenarlar
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Belirtilen kenarlara çizgi eklenmiş view
    func addBorder(at sides: [BorderSide], color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        modifier(SelectiveBorder(sides: sides, color: color, lineWidth: lineWidth))
    }

    /// Sadece üst kenara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Üst kenarına çizgi eklenmiş view
    func topBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.top], color: color, lineWidth: lineWidth)
    }

    /// Sadece alt kenara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Alt kenarına çizgi eklenmiş view
    func bottomBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.bottom], color: color, lineWidth: lineWidth)
    }

    /// Sadece sol kenara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Sol kenarına çizgi eklenmiş view
    func leftBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.left], color: color, lineWidth: lineWidth)
    }

    /// Sadece sağ kenara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Sağ kenarına çizgi eklenmiş view
    func rightBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.right], color: color, lineWidth: lineWidth)
    }

    /// Üst ve sol kenarlara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Üst ve sol kenarlarına çizgi eklenmiş view
    func topLeftBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.top, .left], color: color, lineWidth: lineWidth)
    }

    /// Üst ve sağ kenarlara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Üst ve sağ kenarlarına çizgi eklenmiş view
    func topRightBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.top, .right], color: color, lineWidth: lineWidth)
    }

    /// Alt ve sol kenarlara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Alt ve sol kenarlarına çizgi eklenmiş view
    func bottomLeftBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.bottom, .left], color: color, lineWidth: lineWidth)
    }

    /// Alt ve sağ kenarlara çizgi eklemek için kullanılan modifier
    /// - Parameters:
    ///   - color: Çizgi rengi
    ///   - lineWidth: Çizgi kalınlığı
    /// - Returns: Alt ve sağ kenarlarına çizgi eklenmiş view
    func bottomRightBorder(color: Color = .gray, lineWidth: CGFloat = 1) -> some View {
        addBorder(at: [.bottom, .right], color: color, lineWidth: lineWidth)
    }
}
