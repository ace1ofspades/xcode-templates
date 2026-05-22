//
//  AppSettingsRepository.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 17.10.2024.
//

import Foundation
import Networking

public protocol AppSettingsRepositoryProtocol {
    func getAppSettings() async throws -> AppSettings.Response
}

public class AppSettingsRepository: AppSettingsRepositoryProtocol {
    private let networkService: NetworkService

    public init(networkService: NetworkService = AlamofireNetworkService()) {
        self.networkService = networkService
    }

    public func getAppSettings() async throws -> AppSettings.Response {
        return AppSettings.Response()
    }
}
