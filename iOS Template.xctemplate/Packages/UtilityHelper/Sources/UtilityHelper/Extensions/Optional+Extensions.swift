//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-07-05.
//

import Foundation

public extension Optional where Wrapped: Collection {
    var nilOrIsEmpty: Bool {
        guard let strongSelf = self else { return true }
        return strongSelf.isEmpty
    }
}

public extension Optional where Wrapped == String {
    var nilOrIsEmpty: Bool {
        guard let strongSelf = self else { return true }
        return strongSelf.isEmpty
    }

    var valueOrEmpty: String {
        guard let unwrapped = self else {
            return ""
        }
        return unwrapped
    }
}
