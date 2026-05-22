//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 2.05.2024.
//

import Foundation

public protocol PaginationProtocol: ObservableObject {
    associatedtype T: Identifiable
    var paging: PaginationUIModel<T> { get set }

    func fetchData(_ paging: Paging) async throws -> PaginationModel<T>?

    func getNextPage(after id: String)
    func pullToRefresh() async
    func getPage(_ isNext: Bool)
    func getPageAsync() async
}
