//
//  ResendActivateCodeUseCase.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public class ResendActivateCodeUseCase {
    private let repository: TokenRepositoryProtocol

    public init(repository: TokenRepositoryProtocol = TokenRepository.shared) {
        self.repository = repository
    }

    public func execute(request: ResendActivateCode.Request) async throws -> ResendActivateCode.Response? {
        try await repository.resendActivationCode(request)
    }
}
