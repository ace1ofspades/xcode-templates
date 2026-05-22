//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 14.06.2024.
//

import Foundation

public struct NotEmptyRule: ValidationRule {
    public init() {}
    public func validate<T>(_ value: T?) -> Bool where T : Hashable {
        if let value = value as? String {
            return !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
        return false
    }
    
    public var errorMessage: String { "Field cannot be empty" }
}

public struct NotNullRule: ValidationRule {
    public init() {}
    public func validate<T>(_ value: T?) -> Bool {
        guard value != nil else { return false }
        return true
    }
    
    public var errorMessage: String { "Field cannot be empty" }
}
