//
//  ResendVerifyCodeUseCase.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public class ResendVerifyCodeUseCase {
    private let repository: TokenRepositoryProtocol

    public init(repository: TokenRepositoryProtocol = TokenRepository.shared) {
        self.repository = repository
    }

    public func execute(request: ResendVerifyCode.Request) async throws -> ResendVerifyCode.Response? {
        try await repository.resendVerificationCode(request)
    }
}
