//
//  Data+extensions.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation
import UIKit

public extension Data {
    static func from(value: Any?) -> Data? {
        if let value = value as? String {
            return value.data(using: .utf8)
        } else if let value = value as? Data {
            return value
        } else if let value = value as? URL {
            return try? Data(contentsOf: value)
        } else if let value = value as? UIImage {
            return value.pngData()
        } else if let value = value as? JSONSerialization.WritingOptions {
            return try? JSONSerialization.data(withJSONObject: [:], options: value)
        } else if let value = value as? Int {
            var intValue = value
            return Data(bytes: &intValue, count: MemoryLayout.size(ofValue: intValue))
        } else if let value = value as? Double {
            var doubleValue = value
            return Data(bytes: &doubleValue, count: MemoryLayout.size(ofValue: doubleValue))
        } else if let value = value as? Bool {
            var intValue = value ? 1 : 0
            return Data(bytes: &intValue, count: MemoryLayout.size(ofValue: intValue))
        } else if let value = value as? [String] {
            return try? JSONSerialization.data(withJSONObject: value)
        } else if let value = value as? [Int] {
            return try? JSONSerialization.data(withJSONObject: value)
        } else if let value = value as? [Double] {
            return try? JSONSerialization.data(withJSONObject: value)
        }
        return nil
    }
}
