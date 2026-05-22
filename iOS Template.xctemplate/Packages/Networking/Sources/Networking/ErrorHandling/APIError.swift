//
//  AppError.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation
import Localization

protocol APIErrorProtocol: Decodable {
    var errorTitle: String? { get }
    var errorMessage: String? { get }
}

enum AppError {
    struct CommonError: APIErrorProtocol {
        var errorTitle: String? = nil
        var errorMessage: String? {
            let translatedErrors = errors.map { error in
                let localized = Localization.error(key: String(format: "/Error/%@", error), defaultValue: error)
                return localized
            }
            guard !translatedErrors.isEmpty else { return nil }
            if translatedErrors.count == 1 {
                return translatedErrors.first
            } else {
                let errorList = translatedErrors.joined(separator: "\n•")
                return "•" + errorList
            }
        }

        var success: Bool?
        var errors: [String]
    }

    struct IdentityError: APIErrorProtocol {
        var errorTitle: String? = nil
        var errorMessage: String? {
            errorDescription
        }

        let error: String
        let errorDescription: String

        enum CodingKeys: String, CodingKey {
            case error
            case errorDescription = "error_description"
        }
    }
}

struct APIError: Decodable {
    let error: APIErrorProtocol

    init(from decoder: Decoder) throws {
        if let error = try? AppError.CommonError(from: decoder) {
            self.error = error
        } else if let error = try? AppError.IdentityError(from: decoder) {
            self.error = error
        } else {
            throw DecodingError.dataCorrupted(DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Unknown error type"))
        }
    }
}
