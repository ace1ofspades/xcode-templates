//
//  File.swift
//
//
//  Created by Yusuf Tekin on 19.05.2024.
//

import SwiftUI

/// Bir view'ın pin durumunu takip eden PreferenceKey protokolünü uygulayan yapı
/// - Pin durumu true/false olarak saklanır
/// - Varsayılan değeri false'tur
struct PinnedOffSetKey: PreferenceKey {
    /// Varsayılan pin durumu - başlangıçta false
    static var defaultValue: Bool = false

    /// Birden fazla değeri tek bir değere indirger
    /// - Parameters:
    ///   - value: Mevcut değer
    ///   - nextValue: Yeni gelecek değer
    static func reduce(value: inout Bool, nextValue: () -> Bool) {
        value = nextValue()
    }
}

/// View'ların pin durumunu yönetmek için kullanılan ViewModifier
/// - Scroll pozisyonunu takip eder
/// - Pin durumunu bir Binding ile dışarı iletir
struct PinnedOutModifier: ViewModifier {
    /// Pin durumunu tutan Binding değişkeni
    @Binding var isPinned: Bool

    /// GeometryReader için kullanılan koordinat sistemi anahtarı
    /// - Scroll pozisyonunu takip etmek için kullanılır
    static let CoordinateKey = "PINNED_FRAME_IN"

    /// ViewModifier'ın body yapısı
    /// - Parameter content: Modifiye edilecek view
    /// - Returns: Modifiye edilmiş view
    func body(content: Content) -> some View {
        VStack(spacing: 0) {
            /// Görünmez takip view'ı
            Color.clear
                .frame(maxWidth: .infinity)
                .frame(height: 0)
                .background(
                    /// Pozisyon takibi için GeometryReader
                    GeometryReader { geo in
                        Color.clear
                            .preference(
                                key: PinnedOffSetKey.self,
                                /// minY <= 0 olduğunda view pinlenmiş demektir
                                value: geo.frame(in: .named(Self.CoordinateKey)).minY <= 0
                            )
                    }
                    .frame(height: 0)
                )
                /// Pin durumu değiştiğinde Binding'i güncelle
                .onPreferenceChange(PinnedOffSetKey.self, perform: { value in
                    if self.isPinned != value {
                        self.isPinned = value
                    }
                })
            content
        }
    }
}

/// View protokolüne pin özelliği ekleyen extension
public extension View {
    /// View'a pin özelliği ekler
    /// - Parameter isPinned: Pin durumunu tutan Binding
    /// - Returns: PinnedOutModifier ile modifiye edilmiş view
    func setPinnedOut(isPinned: Binding<Bool>) -> some View {
        modifier(PinnedOutModifier(isPinned: isPinned))
    }
}
