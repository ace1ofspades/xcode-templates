//
//  AuthenticationInterceptor.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Alamofire
import Authentication
import Foundation

enum RefreshTokenError: Error {
    case failed
}

final class AuthenticationInterceptor: RequestInterceptor {
    private let plugins: [PluginType]

    init(plugins: [PluginType]) {
        self.plugins = plugins
    }

    func adapt(_ urlRequest: URLRequest, using state: RequestAdapterState, completion: @escaping (Result<URLRequest, Error>) -> Void) {
        var modifiedRequest = urlRequest

        plugins.forEach { plugin in
            modifiedRequest = plugin.prepare(modifiedRequest)
        }

        guard AuthenticationManager.shared.isAuthenticated() else {
            completion(.success(modifiedRequest))
            return
        }

        guard TokenManager.default.shouldRefresToken(url: urlRequest.url) else {
            completion(.success(modifiedRequest))
            return
        }

        TokenManager.default.addRequestToRetry(modifiedRequest, retry: completion)

        TokenManager.default.refreshToken { succeeded in
            if succeeded {
                TokenManager.default.retryBeforeSending()
            } else {
                completion(.failure(RefreshTokenError.failed))
            }
        }
    }

    func retry(_ request: Request, for session: Session, dueTo error: Error, completion: @escaping (RetryResult) -> Void) {
        if !Connectivity.isConnectedToInternet() {
            TokenManager.default.onNetworkConnectionLost?()
            TokenManager.default.addRequestToRetry(completion)
            return
        }

        if let response = request.task?.response as? HTTPURLResponse, response.statusCode == 401 {
            TokenManager.default.addRequestToRetry(completion)

            TokenManager.default.refreshToken { succeeded in
                if succeeded {
                    TokenManager.default.retryRequests()
                }
            }

        } else {
            completion(.doNotRetryWithError(error))
        }
    }
}
