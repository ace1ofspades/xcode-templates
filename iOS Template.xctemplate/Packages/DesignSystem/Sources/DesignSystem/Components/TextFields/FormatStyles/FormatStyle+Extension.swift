//
//  FormatStyle+Extension.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import Foundation
import SwiftUI

public extension FormatStyle where Self == PhoneNumberFormatStyle {
    static var phoneNumber: PhoneNumberFormatStyle { .init() }
    static var `default`: DefaultFormatStyle { .init() }
}

public extension FormatStyle where Self == CreditCardFormatStyle {
    static var creditCard: CreditCardFormatStyle { .init() }
}

public extension FormatStyle where Self == ExpiryDateFormatStyle {
    static var expiryDate: ExpiryDateFormatStyle { .init() }
}

public extension FormatStyle where Self == CVCFormatStyle {
    static var securityNumber: CVCFormatStyle { .init() }
}
