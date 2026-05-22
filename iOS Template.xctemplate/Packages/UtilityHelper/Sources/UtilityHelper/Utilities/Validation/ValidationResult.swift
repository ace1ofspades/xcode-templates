//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-02-28.
//

import Foundation

public enum ValidationResult: Equatable, Identifiable {
    public var id: String {
        UUID().uuidString
    }

    case success
    case failure(String?)
}

extension ValidationResult {
    public var isSuccess: Bool {
        switch self {
        case .success:
            return true
        case .failure:
            return false
        }
    }
    public var errorMessage: String? {
        switch self {
        case .success:
            return nil
        case let .failure(message):
            return message
        }
    }

    public var state: ValidationState? {
        switch self {
        case .success:
            nil
        case let .failure(string):
            ValidationState.error(string)
        }
    }
}
