//
//  ExpiryDateFormatStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation

public struct ExpiryDateParseStrategy: ParseStrategy {
    public func parse(_ value: String) -> String {
        return value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
    }
}

public struct ExpiryDateFormatStyle: ParseableFormatStyle, Codable {
    public var parseStrategy: ExpiryDateParseStrategy = .init()

    private let separator: String

    public init(separator: String = " / ") {
        self.separator = separator
    }

    public init() {
        separator = " / "
    }

    public init(from decoder: Decoder) throws {
        separator = " / "
    }

    public func encode(to encoder: Encoder) throws {
    }

    public func format(_ value: String) -> String {
        let cleanNumber = value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()

        if cleanNumber.isEmpty {
            return ""
        }

        let limitedNumber = String(cleanNumber.prefix(4))

        switch limitedNumber.count {
        case 1:
            let month = Int(limitedNumber) ?? 0
            if month > 1 {
                return "0\(limitedNumber)"
            } else {
                return limitedNumber
            }
        case 2:
            return limitedNumber
        case 3:
            let month = limitedNumber.prefix(2)
            let year = limitedNumber.dropFirst(2)
            return "\(month)\(separator)\(year)"
        case 4:
            let month = limitedNumber.prefix(2)
            let year = limitedNumber.dropFirst(2)
            return "\(month)\(separator)\(year)"
        default:
            return limitedNumber
        }
    }

    public func parse(_ value: String) -> String {
        return parseStrategy.parse(value)
    }
}
