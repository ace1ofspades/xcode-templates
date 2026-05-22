//
//  GetGoogleCredentialUseCase.swift
//  Networking
//
//  Created by Yusuf Tekin on 11.03.2025.
//

import Foundation

public class GetGoogleCredentialUseCase {
    var repository: TokenRepositoryProtocol

    public init(repository: TokenRepositoryProtocol = TokenRepository.shared) {
        self.repository = repository
    }

    public func execute() async throws -> ExternalAuth.Request {
        try await repository.getGoogleCredentials()
    }
}
