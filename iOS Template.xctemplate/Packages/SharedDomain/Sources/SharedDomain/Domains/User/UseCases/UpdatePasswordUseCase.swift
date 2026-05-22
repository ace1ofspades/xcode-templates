//
//  UpdatePasswordUseCase.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation

public class UpdatePasswordUseCase {
    private let repository: UserRepositoryProtocol

    public init(repository: UserRepositoryProtocol = UserRepository.shared) {
        self.repository = repository
    }

    public func execute(request: UpdatePassword.Request) async throws {
        try await repository.updatePassword(request: request)
    }
}
