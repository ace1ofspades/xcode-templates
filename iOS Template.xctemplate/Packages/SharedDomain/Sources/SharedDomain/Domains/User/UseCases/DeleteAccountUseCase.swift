//
//  DeleteAccountUseCase.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 18.03.2025.
//




import Foundation

public class DeleteAccountUseCase {
    private let repository: UserRepositoryProtocol

    public init(repository: UserRepositoryProtocol = UserRepository.shared) {
        self.repository = repository
    }

    public func execute() async throws {
        try await repository.deleteAccount()
    }
}
