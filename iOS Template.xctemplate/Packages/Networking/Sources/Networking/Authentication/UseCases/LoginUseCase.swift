//
//  LoginUseCase.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public class LoginUseCase {
    private let repository: TokenRepositoryProtocol

    public init(repository: TokenRepositoryProtocol = TokenRepository.shared) {
        self.repository = repository
    }

    public func execute(request: AuthLogin.Request) async throws -> AuthLogin.Response? {
        try await repository.login(request)
    }
}
