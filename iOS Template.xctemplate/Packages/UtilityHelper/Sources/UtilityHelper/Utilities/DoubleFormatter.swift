//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 18.04.2024.
//

import Foundation

public class DoubleFormatter {
    public var str: String
    public init(_ str: String) {
        self.str = str
    }

    public init(_ value: Double) {
        str = String(value)
    }

    public init(_ value: Int) {
        str = String(value)
    }

    public var decimalText: String? {
        guard let number = Double(str) else { return nil }
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: number))
    }

    public var floatText: String {
        str.format("%0.1f")
    }
}
