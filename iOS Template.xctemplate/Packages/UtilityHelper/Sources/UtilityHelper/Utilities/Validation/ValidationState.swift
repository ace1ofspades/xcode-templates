//
//  File.swift
//  
//
//  Created by Eren Bayrak on 2024-02-27.
//

import Foundation
import SwiftUI

public enum ValidationState {
    case info(String?)
    case error(String?)
    case success(String?)
    
    public var onError: Bool {
        switch self {
        case .error:
            return true
        default:
            return false
        }
    }
    
    public var color: Color {
        switch self {
        case .info:
            return .gray
        case .error:
            return .red
        case .success:
            return .green
        }
    }
    
    public var iconName: String {
        switch self {
        case .info, .error:
            return "info.circle"
        case .success:
            return "checkmark.circle"
        }
    }
    
    public var message: String? {
        switch self {
        case .info(let message):
            return message
        case .error(let message):
            return message
        case .success(let message):
            return message
        }
    }
}
