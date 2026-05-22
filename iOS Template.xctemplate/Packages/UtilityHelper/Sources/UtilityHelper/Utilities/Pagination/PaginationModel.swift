//
//  File.swift
//
//
//  Created by Yusuf Tekin on 2.05.2024.
//

import Foundation

public struct PaginationModel<T: Identifiable> {
    public var paging: Paging?
    public var data: [T]?

    public init(paging: Paging? = nil, data: [T]? = nil) {
        self.paging = paging
        self.data = data
    }
}
