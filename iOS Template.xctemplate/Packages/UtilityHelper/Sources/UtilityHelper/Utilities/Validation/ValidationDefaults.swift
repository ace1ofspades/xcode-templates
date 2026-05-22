//
//  File.swift
//
//
//  Created by Yusuf Tekin on 10.06.2024.
//

import Foundation

public class ValidationDefaults {
    public static let namePattern: String = "^[a-zA-ZÇĞİıÖöŞÜçğışü'\\-\\s]{2,50}$"
    public static let emailPattern: String = "^[A-Z0-9a-z._%+-]+@[A-Z0-9a-z.-]+\\.[A-Za-z]{2,64}$"
    public static let usernamePattern: String = "^[a-zA-Z0-9]*$"
    public static let cardNumberPattern: String = "^(?:4[0-9]{12}(?:[0-9]{3})?|[25][1-7][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|(?:2131|1800|35\\d{3})\\d{11})$"

    public static let nameRule: [ValidationRule] = [
        AllowedCharRule(
            charset: CharacterSet.turkishAlphabet
        ),
        MinLenghtRule(
            minLenght: 2
        )
    ]

    public static let usernameRule: [ValidationRule] = [
        MinLenghtRule(
            minLenght: 5
        )
    ]

    public static let emailRule: [ValidationRule] = [
        AllowedCharRule(
            charset: CharacterSet.email
        ),
        RegexpRule(
            pattern: emailPattern
        ),
    ]

    public static let passwordRule: [ValidationRule] = [
        AllowedCharRule(
            charset: CharacterSet.password
        ),
        MinLenghtRule(
            minLenght: 6
        ),
    ]

    public static let passwordAgainRule: [ValidationRule] = [
        AllowedCharRule(
            charset: CharacterSet.password
        ),
        MinLenghtRule(
            minLenght: 6
        ),
    ]
    
    public static let phoneRule: [ValidationRule] = [
        MinLenghtRule(
            minLenght: 10
        )
    ]
    
    public static let cardNameRule: [ValidationRule] = [
        CardNameRule(),
        AllowedCharRule(charset: CharacterSet.turkishAlphabet)
    ]
    
    public static let cardNumberRule: [ValidationRule] = [
        CardNumberRule()
    ]
    
    public static let expireDateRule: [ValidationRule] = [
        ExpireDateRule()
    ]
    
    public static let securityCodeRule: [ValidationRule] = [
        SecurityCodeRule()
    ]
}
