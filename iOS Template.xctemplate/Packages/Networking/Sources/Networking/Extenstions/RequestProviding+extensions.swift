//
//  RequestProviding+extensions.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Alamofire
import Foundation

extension RequestProviding {
    /// Prepares a request for the provided RequestProviding.
    ///
    /// - Returns: An URLRequest object ready to be executed.
    /// - Throws: If there's an error during the request creation.
    func asUrlRequest() throws -> URLRequest {
        // Build the full URL using base URL and path.
        var fullURL = baseURL.appendingPathComponent(path)

        // Append URL parameters if present
        if let urlParameters = urlParameters,
           var components = URLComponents(url: fullURL, resolvingAgainstBaseURL: false) {
            components.queryItems = urlParameters.map {
                URLQueryItem(name: $0.key, value: "\($0.value)")
            }

            fullURL = components.url!
        }

        if let urlArrayParameters = urlArrayParameters,
           var components = URLComponents(url: fullURL, resolvingAgainstBaseURL: false) {
            components.queryItems = urlArrayParameters.reduce(into: components.queryItems ?? [], { partialResult, item in
                for i in item.value {
                    let item = URLQueryItem(name: item.key, value: i)
                    partialResult?.append(item)
                }
            })
            fullURL = components.url!
        }

        var urlRequest = URLRequest(url: fullURL)
        urlRequest.method = Alamofire.HTTPMethod(rawValue: method)

        // Append headers if present
        if let headers = headers {
            urlRequest.headers = HTTPHeaders(headers)
        }

        if HTTPMethod(rawValue: method) != .get {
            if let bodyParameters = bodyParameters {
                if encoding == .JSONEncoding {
                    let jsonData = try JSONSerialization.data(withJSONObject: bodyParameters, options: [])
                    urlRequest.httpBody = jsonData
                    urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
                } else {
                    let parameterArray = bodyParameters.map { key, value in
                        "\(key)=\(percentEscapeString(value))"
                    }

                    let parameterString = parameterArray.joined(separator: "&")
                    urlRequest.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
                    urlRequest.httpBody = parameterString.data(using: .utf8)
                }
            }
        }

        return urlRequest
    }

    func percentEscapeString(_ string: Any) -> String {
        guard let string = string as? String else { return "" }
        var characterSet = CharacterSet.alphanumerics
        characterSet.insert(charactersIn: "-._* ")

        return string
            .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
            .replacingOccurrences(of: " ", with: "+", options: [], range: nil)
    }
}
