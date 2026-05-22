//
//  File.swift
//
//
//  Created by Yusuf Tekin on 25.03.2024.
//

import Foundation

public class PriceFormatter {
    public var value: Double?
    public init(_ value: Double?) {
        self.value = value
    }

    public init(_ value: Int) {
        self.value = Double(value)
    }

    public init(_ value: String?) {
        guard let value = value else {
            return
        }
        self.value = Double(value)
    }
    
    public func format(suffix: String = "", fractionDigits: Int = 0) -> String {
        guard let value = value else {
            return "-"
        }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        formatter.minimumFractionDigits = fractionDigits
        formatter.maximumFractionDigits = 2
        
        let formattedPrice = formatter.string(from: NSNumber(value: value))
        if suffix.isEmpty {
            return formattedPrice ?? "-"
        }
        return formattedPrice?.appending(" " + suffix) ?? "-"
    }
    
    public func formatSeperated() -> (whole: String, fraction: String) {
        guard let value = value else {
            return ("0", "00")
        }
        
        // Tam kısmı ve kuruş kısmını ayır
        let wholeNumber = Int(value)
        let fractionPart = Int((value - Double(wholeNumber)) * 100)
        
        // Tam kısım için formatla
        let wholeFormatter = NumberFormatter()
        wholeFormatter.numberStyle = .decimal
        wholeFormatter.minimumFractionDigits = 0
        wholeFormatter.maximumFractionDigits = 0
        
        // Kuruş kısmı için formatla
        let fractionFormatter = NumberFormatter()
        fractionFormatter.minimumIntegerDigits = 2
        
        // Tam kısmı formatla
        let formattedWholePart = wholeFormatter.string(from: NSNumber(value: wholeNumber)) ?? "-"
        
        // Kuruş kısmı formatla
        let formattedFractionPart = fractionFormatter.string(from: NSNumber(value: fractionPart)) ?? "00"
        
        return (formattedWholePart, formattedFractionPart)
    }
    
    public static func format(_ value: Double?, fractionDigits: Int = 0) -> Double? {
        guard let value = value else {
            return 0
        }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        formatter.locale = Locale.current
        formatter.minimumFractionDigits = fractionDigits
        formatter.maximumFractionDigits = 2
        if let formattedString = formatter.string(from: NSNumber(value: value)),
           let formattedNumber = formatter.number(from: formattedString) {
            return formattedNumber.doubleValue
        }
        return nil
    }

    public static func format(_ value: Double?, suffix: String = "", fractionDigits: Int = 0) -> String {
        guard let value = value else {
            return "-"
        }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        formatter.minimumFractionDigits = fractionDigits
        formatter.maximumFractionDigits = 2
        let formattedPrice = formatter.string(from: NSNumber(value: value))
        if suffix.isEmpty {
            return formattedPrice ?? "-"
        }
        return formattedPrice?.appending(" " + suffix) ?? "-"
    }
}

public struct Money: Decodable {
    public var currency: String?
    public var amount: Double?
    
    enum CodingKeys: String, CodingKey {
        case currency
        case amount
    }
    
    public init(currency: String? = nil, amount: Double? = nil) {
        self.currency = currency
        self.amount = amount
    }
    
    public var priceText: String? {
        PriceFormatter(amount).format()
    }
    
    public var priceTextWithSuffix: String? {
        PriceFormatter(amount).format(suffix: currency ?? "-", fractionDigits: 2)
    }
}
