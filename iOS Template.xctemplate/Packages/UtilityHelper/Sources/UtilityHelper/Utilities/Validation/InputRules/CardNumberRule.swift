//
//  CardNumberRule.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import Localization

public struct CardNumberRule: ValidationRule {
    public var errorMessage: String = Localization.Error.invalidCardNumber

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return false }
        let cleanValue = value.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        guard cleanValue.count >= 13 && cleanValue.count <= 19 else {
            return false
        }
        return luhnCheck(cleanValue)
    }

    private func luhnCheck(_ cardNumber: String) -> Bool {
        var sum = 0
        let digitStrings = cardNumber.reversed().map { String($0) }

        for (index, digitString) in digitStrings.enumerated() {
            guard let digit = Int(digitString) else { return false }

            // Çift sayılı indekslerde rakamı 2 ile çarp
            if index % 2 == 1 {
                let doubledDigit = digit * 2
                // Eğer çarpım 9'dan büyükse, rakamlarını topla (örn: 12 -> 1+2=3)
                sum += doubledDigit > 9 ? doubledDigit - 9 : doubledDigit
            } else {
                sum += digit
            }
        }

        // Geçerli bir kart numarası için toplam 10'a bölünebilir olmalı
        return sum % 10 == 0
    }
}
