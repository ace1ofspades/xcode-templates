//
//  File.swift
//
//
//  Created by Yusuf Tekin on 2.05.2024.
//

import Foundation
import SwiftUI

public extension PaginationProtocol {
    func getNextPage(after id: T.ID) {
        guard id == getLastItemId() && !paging.isPageLoading else { return }
        getPage(true)
    }

    private func getLastItemId() -> T.ID? {
        guard let itemList = paging.itemList, !itemList.isEmpty else { return nil }
        let dropCount = min(itemList.count, 10) - 1
        return itemList.dropLast(dropCount).last?.id
    }

    // MARK: Pull To Refresh

    @MainActor
    func pullToRefresh() async {
        await fetchData()
    }

    // MARK: - Private

    // MARK: FetchData Task

    func getPage(_ isNext: Bool = false) {
        Task { @MainActor in
            await fetchData(isNext)
        }
    }

    @MainActor
    func getPageAsync() async {
        await fetchData()
    }

    // MARK: Fetch List Data

    @MainActor
    private func fetchData(_ isNext: Bool = false) async {
        if !isNext {
            paging.paging.reset()
        } else {
            guard let index = paging.paging.nextPageIndex else { return }
            paging.paging.pageIndex = index
        }

        let requestPage = paging.paging

        paging.isPageLoading = true
        do {
            if let response = try await fetchData(requestPage),
               let data = response.data,
               let paging = response.paging {
                if isNext {
                    withAnimation(.snappy) {
                        if self.paging.isReverse {
                            self.paging.itemList?.insert(contentsOf: data, at: 0)
                        } else {
                            self.paging.itemList?.append(contentsOf: data)
                        }
                    }
                } else {
                    self.paging.itemList = data
                }
                self.paging.paging = paging
            }
        } catch {
        }
        paging.isPageLoading = false
    }
}
