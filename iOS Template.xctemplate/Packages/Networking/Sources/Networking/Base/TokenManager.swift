//
//  TokenManager.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Alamofire
import Authentication
import Foundation

public class TokenManager {
    public static let `default` = TokenManager()
    public var onError: ((PresentableError) -> Void)?
    public var onNetworkConnectionLost: (() -> Void)?

    private var excludedPathsForRefreshToken: [String] = [
        "/connect/token",
    ]

    var isTokenExpired: Bool {
        return Authentication.shared.isExpired
    }

    private var isRefreshing = false
    private var requestsToRetry: [(RetryResult) -> Void] = []
    private var urlRequestsToRetry: [URLRequest: (Result<URLRequest, Error>) -> Void] = [:]

    func refreshToken(completion: @escaping (_ succeeded: Bool) -> Void) {
        // Refresh token removed. Will be deleted when checked if refresh token is set.
//        guard !isRefreshing else { return }
//        guard AuthenticationManager.shared.isAuthenticated() else { return }
//        isRefreshing = true
//
//        Task {
//            do {
//                try await useCase.execute()
//                completion(true)
//                isRefreshing = false
//            } catch {
//                await AuthenticationManager.shared.signOut()
//                completion(false)
//                isRefreshing = false
//            }
//        }
    }

    // MARK: - Retry after failing

    public func retryRequests() {
        requestsToRetry.forEach { retry in
            retry(.retry)
        }
        requestsToRetry.removeAll()
    }

    func addRequestToRetry(_ retry: @escaping (RetryResult) -> Void) {
        requestsToRetry.append(retry)
    }

    // MARK: - Retry before sending

    func addRequestToRetry(_ request: URLRequest, retry: @escaping (Result<URLRequest, Error>) -> Void) {
        urlRequestsToRetry[request] = retry
    }

    func retryBeforeSending() {
        guard let newToken = Authentication.shared.token?.accessToken else {
            #warning("Don't forget to remove it")
            fatalError("There is something sooooooooooooooo wrong")
        }

        urlRequestsToRetry.forEach { request, callback in
            var mutableRequest = request

            mutableRequest.setValue("Bearer \(newToken)", forHTTPHeaderField: "Authorization")

            callback(.success(mutableRequest))
        }

        urlRequestsToRetry.removeAll()
    }

    func shouldRefresToken(url: URL?) -> Bool {
        return false
        guard let url, isTokenExpired else { return false }

        var path: String?
        if #available(iOS 16.0, *) {
            path = url.path()
        } else {
            path = url.path
        }

        guard let path else { return true }

        return excludedPathsForRefreshToken.contains(path) == false
    }
}
