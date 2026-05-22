//
//  File.swift
//
//
//  Created by Yusuf Tekin on 11.07.2024.
//

import SwiftUI
import UtilityHelper

public struct NavigationToolbarItem<Model: ToolbarItemModel, T: Hashable & Naming>: View {
    public var model: Model
    public var isSelected: Bool
    @State var isPresented: Bool = false
    @Binding var activeTab: Model

    var title: String
    @Binding var selected: T
    var options: [T]
    var text: ((T) -> String?)?

    public init(
        model: Model,
        isSelected: Bool,
        title: String,
        selected: Binding<T>,
        options: [T],
        activeTab: Binding<Model>,
        text: ((T) -> String?)? = nil
    ) {
        self.model = model
        self.isSelected = isSelected
        self.title = title
        _selected = selected
        self.options = options
        _activeTab = activeTab
        self.text = text
    }

    public var body: some View {
        Button(action: {
            if activeTab == model {
                isPresented = true
            } else {
                activeTab = model
            }
        }, label: {
            VStack(alignment: .center, spacing: 0) {
                HStack {
                    Text(text?(selected) ?? selected.title)
                        .padding(.vertical, 16)
                        .contentShape(.rect)
                    Image(asset: .expandMore)
                        .resizable()
                        .renderingMode(.template)
                        .foregroundColor(isSelected ? .Secondary.base : .Default.base)
                        .frame(width: 24, height: 24)
                }
                if isSelected {
                    Color.Secondary.base.frame(height: 1)
                } else {
                    Color.clear.frame(height: 1)
                }
            }
        })
        .buttonStyle(.plain)
        .sheet(isPresented: $isPresented, content: {
            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .padding(16)
                Divider()
                List {
                    RadioButtonGroup(
                        items: options,
                        selectedItem: $selected,
                        selectedTextColor: Color.Primary.base
                    ) { item in
                        item.title
                    }
                    .buttonStyle(.automatic)
                }
                .listStyle(PlainListStyle())
            }
            .padding(.top, 32)
            .onChange(of: selected) { _ in
                isPresented = false
            }

        })
    }
}
