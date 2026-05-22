//
//  File.swift
//  
//
//  Created by Eren Bayrak on 2024-02-28.
//

import Foundation

public protocol ValidationRule {
    func validate<T: Hashable>(_ value: T?) -> Bool
    var errorMessage: String { get }
}
