//
//  DispatchQueue+extensions.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

extension DispatchQueue {
    /// Bridge an async function to a completion handler pattern.
    /// - Parameters:
    ///   - work: An async function that produces a result or throws an error.
    ///   - completion: A closure to be called when the async function is complete.
    func bridgeAsync<T>(
        execute work: @escaping () async throws -> T,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        Task {
            do {
                let result = try await work()
                self.async {
                    completion(.success(result))
                }
            } catch {
                self.async {
                    completion(.failure(error))
                }
            }
        }
    }
}
