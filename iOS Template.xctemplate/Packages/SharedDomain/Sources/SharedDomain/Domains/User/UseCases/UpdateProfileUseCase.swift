//
//  File.swift
//
//
//  Created by Yusuf Tekin on 9.04.2024.
//

import Foundation

public class UpdateProfileUseCase {
    private let repository: UserRepositoryProtocol

    public init(repository: UserRepositoryProtocol = UserRepository.shared) {
        self.repository = repository
    }

    public func execute(request: UpdateProfile.Request) async throws {
        try await repository.updateUserInfo(request: request)
    }
}
