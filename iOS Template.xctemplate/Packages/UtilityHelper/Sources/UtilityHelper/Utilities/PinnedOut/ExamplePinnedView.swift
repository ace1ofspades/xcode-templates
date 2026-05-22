//
//  ContentView.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI

// MARK: - ExamplePinnedView Örnek Kullanım

/// Pin özelliğini gösteren örnek view yapısı
struct ExamplePinnedView: View {
    /// Pin durumunu tutan state değişkeni
    @State private var isPinned: Bool = false

    /// Örnek liste verileri
    let items = Array(1 ... 50).map { "Item \($0)" }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack {
                    /// Pin durumuna göre değişen header
                    if isPinned {
                        Text("📌 Pinned State")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green.opacity(0.3))
                    } else {
                        Text("Normal State")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.3))
                    }

                    /// Liste içeriği
                    LazyVStack {
                        ForEach(items, id: \.self) { item in
                            Text(item)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.gray.opacity(0.2))
                        }
                    }
                }
                /// Pin özelliğini aktifleştirme
                .setPinnedOut(isPinned: $isPinned)
            }
            .navigationTitle("Pin Example")
            /// Container view'a koordinat sistemi ekleme
            .setPinnedContainer()
        }
    }
}

/// Preview provider
struct ExamplePinnedView_Previews: PreviewProvider {
    static var previews: some View {
        ExamplePinnedView()
    }
}
