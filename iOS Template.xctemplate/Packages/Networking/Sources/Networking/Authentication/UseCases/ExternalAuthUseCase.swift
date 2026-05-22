//
//  ExternalAuthUseCase.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public class ExternalAuthUseCase {
    private let repository: TokenRepositoryProtocol

    public init(repository: TokenRepositoryProtocol = TokenRepository.shared) {
        self.repository = repository
    }

    public func execute(request: ExternalAuth.Request) async throws {
        try await repository.externalAuth(request)
    }
}
