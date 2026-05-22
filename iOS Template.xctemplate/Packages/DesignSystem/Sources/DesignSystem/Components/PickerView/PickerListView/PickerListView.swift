//
//  File.swift
//
//
//  Created by Yusuf Tekin on 13.05.2024.
//

import SwiftUI
import Localization

public struct PickerListView<ViewModel, Row, Header>: View where ViewModel: PickerListViewModel, Row: View, Header: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: ViewModel
    var row: (ViewModel.T, Bool) -> Row
    var header: (() -> Header)?

    public init(
        viewModel: ViewModel,
        row: @escaping (ViewModel.T, Bool) -> Row,
        header: (() -> Header)? = nil
    ) {
        self.viewModel = viewModel
        self.row = row
        self.header = header
    }

    public var body: some View {
        ScrollView {
            VStack {
                warningBox
                LazyVStack(spacing: viewModel.spacing, pinnedViews: [.sectionHeaders, .sectionFooters]) {
                    Section {
                        sectionRows
                    } header: {
                        if let header = header {
                            header()
                        }
                    }
                }
            }
        }
        .padding(.top, 34)
        .overlay(alignment: .top) {
            grabberView
        }
    }

    var grabberView: some View {
        Rectangle()
            .fill(Color.gray)
            .frame(width: 135, height: 5)
            .cornerRadius(2.5)
            .padding(.top, 8)
            .padding(.bottom, 21)
    }

    @ViewBuilder
    var sectionRows: some View {
        if viewModel.itemList.isEmpty, let emptyStateMessage = viewModel.emptyStateMessage {
            EmptyStateView(message: emptyStateMessage)
        } else {
            ForEach(viewModel.itemList, id: \.id) { item in
                row(item, viewModel.selectedList.contains(item))
                    .onTapGesture {
                        if viewModel.rowTap(item) {
                            dismiss()
                        }
                    }
            }
        }
    }

    @ViewBuilder
    var warningBox: some View {
        if let selectionCount = viewModel.selectionCount, viewModel.selectedList.count >= selectionCount {
            VStack {
                Text(String(format: "En fazla %@ seçebilirsiniz.", selectionCount.description))
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.Warning.lighter)
            )
        }
    }
}
