//
//  CVCFormatStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import SwiftUI

public struct CVCParseStrategy: ParseStrategy {
    public func parse(_ value: String) -> String {
        return value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
    }
}

public struct CVCFormatStyle: ParseableFormatStyle, Codable {
    public var parseStrategy: CVCParseStrategy = .init()

    private let maxLength: Int

    public init(maxLength: Int = 4) {
        self.maxLength = maxLength
    }

    public init() {
        maxLength = 4
    }

    public init(from decoder: Decoder) throws {
        maxLength = 4
    }

    public func encode(to encoder: Encoder) throws {
    }

    public func format(_ value: String) -> String {
        let cleanNumber = value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()

        if cleanNumber.isEmpty {
            return ""
        }

        return String(cleanNumber.prefix(maxLength))
    }

    public func parse(_ value: String) -> String {
        return parseStrategy.parse(value)
    }
}
