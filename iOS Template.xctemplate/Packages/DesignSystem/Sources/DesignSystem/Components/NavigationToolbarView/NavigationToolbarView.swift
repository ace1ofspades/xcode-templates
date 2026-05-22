//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 11.07.2024.
//

import SwiftUI

public struct NavigationToolbarView<Model: ToolbarItemModel, Content: View>: View {
    public typealias TabCallback = ((Model) -> Content?)?

    var tabs: [Model] = []
    @Binding public var activeTab: Model
    var tabItem: TabCallback

    public init(
        tabs: [Model],
        activeTab: Binding<Model>,
        tabItem: TabCallback
    ) {
        self.tabs = tabs
        self._activeTab = activeTab
        self.tabItem = tabItem
    }

    public var body: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .center, spacing: 12) {
                ForEach(tabs) { tab in
                    if tab.isDropdown, let tabItem = tabItem?(tab) {
                        tabItem
                    }else {
                        Button(action: {
                            activeTab = tab
                        }, label: {
                            VStack(alignment: .center, spacing: 0) {
                                Text(tab.name)
                                    .padding(.vertical, 16)
                                    .contentShape(.rect)
                                if activeTab == tab {
                                    Color.Secondary.base.frame(height: 1)
                                } else {
                                    Color.clear.frame(height: 1)
                                }
                            }
                        })
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

extension NavigationToolbarView where Content == EmptyView {
    public init(
        tabs: [Model],
        activeTab: Binding<Model>
    ) {
        self.init(
            tabs: tabs,
            activeTab: activeTab,
            tabItem: nil
        )
    }
}
