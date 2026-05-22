//
//  File.swift
//
//
//  Created by Yusuf Tekin on 2.05.2024.
//

import Combine
import Foundation

fileprivate struct ExampleItemModel: Identifiable {
    var id: String = UUID().uuidString
    var r: Double
    var g: Double
    var b: Double
}

fileprivate protocol PaginationUsageExampleViewModel: PaginationProtocol {
    var paging: PaginationUIModel<ExampleItemModel> { get }
}

fileprivate class DefaultPaginationUsageExampleViewModel: PaginationUsageExampleViewModel {
    @Published var paging: PaginationUIModel<ExampleItemModel> = .default

    init() {
        exampleGet()
    }

    // MARK: ViewModel methods

    func exampleGet() {
        DispatchQueue.main.async {
            self.getPage()
        }
    }

    // MARK: Protocol Methods
    /**
     fetchData will be used for paging and pull to refresh
     */
    @MainActor
    func fetchData(_ paging: Paging) async throws -> PaginationModel<ExampleItemModel>? {
        // execute request here
        do {
            if #available(iOS 16.0, *) {
                try await Task.sleep(for: .seconds(2))
                var paging = paging
                paging.hasNextPage = true
                let size = paging.pageSize ?? 10
                let index = paging.pageIndex ?? 1
                
                let paginationModel = PaginationModel(
                    paging: paging,
                    data: (1...10).map { 
                        ExampleItemModel(
                            r: colorForIndex(index, size, $0).0,
                            g: colorForIndex(index, size, $0).1,
                            b: colorForIndex(index, size, $0).2
                        )
                    }
                )
                return paginationModel
            } else {
                // Fallback on earlier versions
            }
        } catch {
            
        }
        return nil
    }
    
    func colorForIndex(_ index: Int, _ size: Int, _ value: Int) -> (Double, Double, Double) {
        let color = Double(value) / 10
        let def = Double(size) / 20
        
        let r = index % 3 == 0 ? color : def
        let g = index % 3 == 1 ? color : def
        let b = index % 3 == 2 ? color : def
        
        return (r, g, b)
    }
}

import SwiftUI
fileprivate struct PaginationUsageExampleView<ViewModel: PaginationUsageExampleViewModel>: View {
    @ObservedObject var viewModel: ViewModel

    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(viewModel.paging.itemList ?? []) { item in
                    Color.init(red: item.r, green: item.g, blue: item.b)
                        .frame(height: 120)
                        .onAppear {
                            // Call next page here
                            // if item id is not last then it wont call next page
                            viewModel.getNextPage(after: item.id)
                        }
                }
                if viewModel.paging.isPageLoading {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                }
            }
        }
        .refreshable(action: {
            do {
                await viewModel.pullToRefresh()
            }
        })
    }
}

struct Pagination_Preview: PreviewProvider {
    static var previews: some View {
        PaginationUsageExampleView(viewModel: DefaultPaginationUsageExampleViewModel())
    }
}
