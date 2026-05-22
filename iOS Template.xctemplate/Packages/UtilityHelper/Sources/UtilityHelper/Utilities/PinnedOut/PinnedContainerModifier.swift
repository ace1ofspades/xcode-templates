//
//  File.swift
//
//
//  Created by Yusuf Tekin on 19.05.2024.
//

import SwiftUI

/// Pin işlemi için gerekli koordinat sistemini container view'a ekleyen ViewModifier
/// - Container view için koordinat sistemi referansını sağlar
/// - setPinnedOut modifier'ı ile birlikte çalışır
struct PinnedContainerModifier: ViewModifier {
    /// ViewModifier'ın body yapısı
    /// - Parameter content: Modifiye edilecek container view
    /// - Returns: Koordinat sistemi eklenmiş container view
    func body(content: Content) -> some View {
        content
            .coordinateSpace(name: PinnedOutModifier.CoordinateKey)
    }
}

/// View protokolüne pin container özelliği ekleyen extension
public extension View {
    /// Container view'a pin işlemi için gerekli koordinat sistemini ekler
    /// - Returns: PinnedContainerModifier ile modifiye edilmiş view
    /// - Not: Bu modifier, setPinnedOut modifier'ı ile birlikte kullanılmalıdır
    func setPinnedContainer() -> some View {
        modifier(PinnedContainerModifier())
    }
}
