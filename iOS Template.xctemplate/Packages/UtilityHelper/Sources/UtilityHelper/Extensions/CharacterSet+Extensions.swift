//
//  File.swift
//
//
//  Created by Yusuf Tekin on 10.06.2024.
//

import Foundation

public extension CharacterSet {
    private static let numbers: Self = CharacterSet(charactersIn: "0" ... "9")
    private static let basicLatinLowercased: Self = CharacterSet(charactersIn: "a" ... "z")
    private static let basicLatinUppercased: Self = CharacterSet(charactersIn: "A" ... "Z")
    private static let basicLatin: Self = basicLatinLowercased.union(basicLatinUppercased)

    private static let turkishSpecials: Self = CharacterSet(charactersIn: "ÇçĞğİıÖöŞşÜü")
    private static let emailSpecials: Self = CharacterSet(charactersIn: "._%@+-")

    static let turkishAlphabet: Self = basicLatin.union(turkishSpecials).union(CharacterSet.whitespaces)
    static let withNumbers: Self = turkishAlphabet.union(numbers)
    static let email: Self = basicLatin.union(numbers).union(emailSpecials)
    static let username: Self = basicLatin.union(numbers)
    static let password: Self = CharacterSet.uppercaseLetters
        .union(CharacterSet.lowercaseLetters)
        .union(CharacterSet.decimalDigits)
        .union(CharacterSet.punctuationCharacters)
        .union(CharacterSet.symbols)

    func inserted(charactersIn string: String) -> Self {
        var charset = self
        charset.insert(
            charactersIn: string
        )
        return charset
    }
}
