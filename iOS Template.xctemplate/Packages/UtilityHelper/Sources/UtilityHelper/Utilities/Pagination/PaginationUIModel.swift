//
//  File.swift
//
//
//  Created by Yusuf Tekin on 2.05.2024.
//

import Foundation

public struct PaginationUIModel<T: Identifiable> {
    public var paging: Paging
    public var itemList: [T]?
    public var isPageLoading: Bool = false
    public var isReverse: Bool = false
    
    public init(paging: Paging, itemList: [T]? = nil, isPageLoading: Bool = false, isReverse: Bool = false) {
        self.paging = paging
        self.itemList = itemList
        self.isPageLoading = isPageLoading
        self.isReverse = isReverse
    }
}

public extension PaginationUIModel {
    static var `default`: Self {
        Self<T>(paging: Paging())
    }

    static var reverse: Self {
        Self<T>(paging: Paging(), isReverse: true)
    }
}
