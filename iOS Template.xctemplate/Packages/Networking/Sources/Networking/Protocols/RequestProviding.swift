//
//  RequestProviding.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

public enum Encoding {
    case JSONEncoding
    case URLEncoding
}

/// Protocol defining the requirements for an API request.
public protocol RequestProviding {
    /// The base URL of the request.
    var baseURL: URL { get }

    /// The HTTP method of the request.
    var method: String { get }

    /// The path component of the request.
    var path: String { get }

    /// The parameters to be used on the URL.
    var urlParameters: [String: String]? { get }

    /// The array parameters to be used on the URL.
    var urlArrayParameters: [String: [String]]? { get }

    /// The parameters to be used in the request.
    var bodyParameters: [String: Any]? { get }

    /// The parameters to be used in the upload for multipartform
    var formParameters: [String: Data]? { get }

    /// The headers of the request.
    var headers: [String: String]? { get }

    var encoding: Encoding { get }
}

public extension RequestProviding {
    var headers: [String: String]? {
        return nil
    }

    var urlParameters: [String: String]? {
        return nil
    }

    var urlArrayParameters: [String: [String]]? {
        return nil
    }

    var bodyParameters: [String: Any]? { return nil }

    var formParameters: [String: Data]? { return nil }

    var encoding: Encoding { .JSONEncoding }
}
