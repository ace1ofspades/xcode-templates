//
//  ForgetPasswordSendUseCase.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public class ForgetPasswordSendUseCase {
    private let repository: TokenRepositoryProtocol

    public init(repository: TokenRepositoryProtocol = TokenRepository.shared) {
        self.repository = repository
    }

    public func execute(request: ForgetPasswordSend.Request) async throws -> ForgetPasswordSend.Response {
        try await repository.sendForgetPassword(request)
    }
}
