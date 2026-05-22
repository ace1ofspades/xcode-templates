//
//  File.swift
//
//
//  Created by Yusuf Tekin on 29.02.2024.
//

import SwiftUI

public struct RadioButton<T: Hashable>: View {
    typealias TextCallback = (_ item: T) -> String

    var item: T
    @Binding var selectedItem: T
    var text: TextCallback
    var description: TextCallback?
    var selectedTextColor: Color = .Layout.foreground
    var fullWidth: Bool = true

    public var body: some View {
        Button(action: {
            withAnimation {
                selectedItem = item
            }
        }) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .center, spacing: 10) {
                    Text(text(item))
                        .foregroundColor(isSelected ? selectedTextColor : Color.Layout.foreground)
                        .multilineTextAlignment(.leading)
                    Spacer()
                    Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20, height: 20)
                        .foregroundStyle(isSelected ? Color.Primary.base : Color.Default.base)
                }
                if let description {
                    Text(description(item))
                        .multilineTextAlignment(.leading)
                }
            }
        }
    }

    var isSelected: Bool {
        selectedItem == item
    }
}
