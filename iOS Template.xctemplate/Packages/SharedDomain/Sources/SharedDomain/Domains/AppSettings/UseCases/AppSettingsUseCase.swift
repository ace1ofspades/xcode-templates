//
//  AppSettingsUseCase.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 17.10.2024.
//

import Foundation

public class AppSettingsUseCase {
    private let repository: AppSettingsRepositoryProtocol

    public init(repository: AppSettingsRepositoryProtocol = AppSettingsRepository()) {
        self.repository = repository
    }

    public func execute() async throws -> AppSettings.Response {
        try await repository.getAppSettings()
    }
}
