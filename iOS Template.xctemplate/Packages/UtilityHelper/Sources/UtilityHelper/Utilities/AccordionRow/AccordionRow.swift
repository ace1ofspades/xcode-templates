//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 4.06.2024.
//

import SwiftUI

public struct AccordionRow<Content: View, Label: View>: View {
    @State var expanded: Bool
    @ViewBuilder var title: (Bool) -> Label
    @ViewBuilder var content: (Binding <Bool>) -> Content

    public init(
        expanded: Bool = false,
        @ViewBuilder title: @escaping (Bool) -> Label,
        @ViewBuilder content: @escaping (Binding <Bool>) -> Content
    ) {
        self.expanded = expanded
        self.title = title
        self.content = content
    }

    public var body: some View {
        VStack(spacing: 0) {
            headerView
            divider.frame(height: 1)
            if expanded {
                rowContent
                divider.frame(height: 1)
            }
        }
    }

    var divider: some View {
        Color.gray.opacity(0.2)
            .opacity(1)
    }

    @ViewBuilder
    var headerView: some View {
        Button {
            withAnimation {
                expanded.toggle()
            }
        } label: {
            title(expanded)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    var rowContent: some View {
        if expanded {
            content($expanded)
        }
    }
}


public extension AccordionRow {
    init(
        expanded: Bool = false,
        @ViewBuilder title: @escaping (Bool) -> Label,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.init(expanded: expanded, title: title) { _ in
            content()
        }
    }
}
