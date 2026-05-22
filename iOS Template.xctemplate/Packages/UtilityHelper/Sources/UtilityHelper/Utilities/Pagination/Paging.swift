//
//  File 2.swift
//
//
//  Created by Yusuf Tekin on 2.05.2024.
//

import Foundation

public struct Paging {
    public var pageIndex: Int?
    public var pageSize: Int?
    public var totalPages: Int?
    public var totalCount: Int?
    public var hasPreviousPage: Bool?
    public var hasNextPage: Bool?
    public var genericItem: Any?

    public init(pageIndex: Int? = 1, pageSize: Int? = 20, totalPages: Int? = nil, totalCount: Int? = nil, hasPreviousPage: Bool? = nil, hasNextPage: Bool? = nil, genericItem: Any? = nil) {
        self.pageIndex = pageIndex
        self.pageSize = pageSize
        self.totalPages = totalPages
        self.totalCount = totalCount
        self.hasPreviousPage = hasPreviousPage
        self.hasNextPage = hasNextPage
        self.genericItem = genericItem
    }

    var nextPageIndex: Int? {
        if let pageIndex = pageIndex, hasNextPage == true {
            return pageIndex + 1
        }
        return nil
    }

    mutating func reset() {
        self = Self(pageSize: pageSize)
    }

    static var `default`: Self {
        Self()
    }
}
