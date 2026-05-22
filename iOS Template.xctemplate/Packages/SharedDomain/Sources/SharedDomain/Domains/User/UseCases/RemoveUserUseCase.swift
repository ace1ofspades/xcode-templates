//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-06-11.
//

import Foundation

public class RemoveUserUseCase {
    private let repository: UserRepositoryProtocol

    public init(repository: UserRepositoryProtocol = UserRepository.shared) {
        self.repository = repository
    }

    public func execute() {
        repository.remove()
    }
}
