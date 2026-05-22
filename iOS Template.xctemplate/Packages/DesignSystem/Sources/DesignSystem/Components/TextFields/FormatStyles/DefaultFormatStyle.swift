//
//  DefaultFormatStyle.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import Foundation

public struct DefaultParseStrategy: ParseStrategy {
    public func parse(_ value: String) -> String { value }
}

public struct DefaultFormatStyle: ParseableFormatStyle, Codable {
    public var parseStrategy: DefaultParseStrategy = .init()

    public init() {}

    public init(from decoder: Decoder) throws {
    }

    public func encode(to encoder: Encoder) throws {
    }

    public func format(_ value: String) -> String { value }

    public func parse(_ value: String) -> String { value }
}
