//
//  PhoneNumberParseStrategy.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import Foundation

public struct PhoneNumberParseStrategy: ParseStrategy {
    public func parse(_ value: String) -> String {
        return value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
    }
}

public struct PhoneNumberFormatStyle: ParseableFormatStyle, Codable {
    public var parseStrategy: PhoneNumberParseStrategy = .init()

    public init() {}

    public init(from decoder: Decoder) throws {
        // Gerekli init metodu
    }

    public func encode(to encoder: Encoder) throws {
        // Gerekli encode metodu
    }

    public func format(_ value: String) -> String {
        // Sadece rakamları al
        let cleanNumber = value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()

        // 10 haneden fazlasını kes
        let limitedNumber = String(cleanNumber.prefix(10))

        switch limitedNumber.count {
        case 1 ... 3:
            return "(\(limitedNumber)"
        case 4 ... 6:
            return "(\(limitedNumber.prefix(3))) \(limitedNumber.dropFirst(3))"
        case 7 ... 8:
            let areaCode = limitedNumber.prefix(3)
            let midThree = limitedNumber[limitedNumber.index(limitedNumber.startIndex, offsetBy: 3) ..< limitedNumber.index(limitedNumber.startIndex, offsetBy: 6)]
            let lastFour = limitedNumber.dropFirst(6)
            return "(\(areaCode)) \(midThree) \(lastFour)"
        case 9 ... 10:
            let areaCode = limitedNumber.prefix(3)
            let midThree = limitedNumber[limitedNumber.index(limitedNumber.startIndex, offsetBy: 3) ..< limitedNumber.index(limitedNumber.startIndex, offsetBy: 6)]
            let lastFour = limitedNumber.dropFirst(6)
            let firstTwo = lastFour.prefix(2)
            let lastTwo = lastFour.dropFirst(2)
            return "(\(areaCode)) \(midThree) \(firstTwo) \(lastTwo)"
        default:
            return limitedNumber
        }
    }

    public func parse(_ value: String) -> String {
        return value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
    }
}
