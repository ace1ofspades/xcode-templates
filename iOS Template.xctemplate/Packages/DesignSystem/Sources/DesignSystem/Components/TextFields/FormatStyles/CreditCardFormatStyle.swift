//
//  CreditCardFormatStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation

public struct CreditCardParseStrategy: ParseStrategy {
    public func parse(_ value: String) -> String {
        return value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
    }
}

public struct CreditCardFormatStyle: ParseableFormatStyle, Codable {
    public var parseStrategy: CreditCardParseStrategy = .init()

    private let cardPatterns: [String: [Int]] = [
        "default": [4, 4, 4, 4], // Standart 16 haneli formatlama (4-4-4-4)
        "amex": [4, 6, 5], // American Express (4-6-5)
        "diners": [4, 6, 4], // Diners Club (4-6-4)
    ]

    public enum CardType {
        case visa
        case mastercard
        case amex
        case discover
        case dinersClub
        case jcb
        case other
        case auto // Otomatik tespit
    }

    private let cardType: CardType
    private let separator: String

    public init(cardType: CardType = .auto, separator: String = " ") {
        self.cardType = cardType
        self.separator = separator
    }

    public init() {
        cardType = .auto
        separator = " "
    }

    public init(from decoder: Decoder) throws {
        cardType = .auto
        separator = " "
    }

    public func encode(to encoder: Encoder) throws {
    }

    private func detectCardType(number: String) -> CardType {
        let firstDigits = number.prefix(6)

        // Visa: 4 ile başlar
        if number.hasPrefix("4") {
            return .visa
        }

        // Mastercard: 51-55 aralığında veya 2221-2720 aralığında başlar
        if let prefix2 = Int(number.prefix(2)), (51 ... 55).contains(prefix2) {
            return .mastercard
        }
        if let prefix4 = Int(number.prefix(4)), (2221 ... 2720).contains(prefix4) {
            return .mastercard
        }

        // American Express: 34 veya 37 ile başlar
        if let prefix2 = Int(number.prefix(2)), [34, 37].contains(prefix2) {
            return .amex
        }

        // Discover: 6011, 622126-622925, 644-649, 65 ile başlar
        if number.hasPrefix("6011") || number.hasPrefix("65") {
            return .discover
        }
        if let prefix3 = Int(number.prefix(3)), (644 ... 649).contains(prefix3) {
            return .discover
        }
        if let prefix6 = Int(number.prefix(6)), (622126 ... 622925).contains(prefix6) {
            return .discover
        }

        // Diners Club: 300-305, 36, 38, 39 ile başlar
        if let prefix2 = Int(number.prefix(2)), [36, 38, 39].contains(prefix2) {
            return .dinersClub
        }
        if let prefix3 = Int(number.prefix(3)), (300 ... 305).contains(prefix3) {
            return .dinersClub
        }

        // JCB: 35 ile başlar
        if number.hasPrefix("35") {
            return .jcb
        }

        return .other
    }

    private func getPattern(for cardType: CardType, number: String) -> [Int] {
        let detectedType = cardType == .auto ? detectCardType(number: number) : cardType

        switch detectedType {
        case .amex:
            return cardPatterns["amex"]!
        case .dinersClub:
            return cardPatterns["diners"]!
        default:
            return cardPatterns["default"]!
        }
    }

    public func format(_ value: String) -> String {
        let cleanNumber = value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()

        if cleanNumber.isEmpty {
            return ""
        }

        let pattern = getPattern(for: cardType, number: cleanNumber)

        var result = ""
        var currentIndex = cleanNumber.startIndex
        var remainingDigits = cleanNumber.count

        for groupSize in pattern {
            if currentIndex >= cleanNumber.endIndex {
                break
            }

            let digitsInGroup = min(groupSize, remainingDigits)

            let endIndex = cleanNumber.index(currentIndex, offsetBy: digitsInGroup, limitedBy: cleanNumber.endIndex) ?? cleanNumber.endIndex
            let group = cleanNumber[currentIndex ..< endIndex]

            if !result.isEmpty {
                result += separator
            }
            result += String(group)

            currentIndex = endIndex
            remainingDigits -= digitsInGroup
        }

        return result
    }

    public func parse(_ value: String) -> String {
        return parseStrategy.parse(value)
    }
}
