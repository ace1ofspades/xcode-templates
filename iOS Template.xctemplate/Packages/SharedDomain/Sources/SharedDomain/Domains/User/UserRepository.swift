//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-06-11.
//

import Foundation
import Networking

public protocol UserRepositoryProtocol {
    func getUser() throws -> User
    func setup() async throws
    func updateUserInfo(request: UpdateProfile.Request) async throws
    func updatePassword(request: UpdatePassword.Request) async throws
    func remove()
    func deleteAccount() async throws
}

public class UserRepository: UserRepositoryProtocol {
    public enum UserError: Error {
        case userNotFound
    }

    public static let shared: UserRepositoryProtocol = UserRepository()
    public private(set) var user: User?

    let networkService: NetworkService

    public init(networkService: NetworkService = AlamofireNetworkService()) {
        self.networkService = networkService
    }

    public func getUser() throws -> User {
        guard let user else { throw UserError.userNotFound }
        return user
    }

    public func setup() async throws {
        let apiRequest = GetAccountInfoAPI()
        let response: NetworkResponse<GetAccountInfoDTO.Response> = try await networkService.execute(request: apiRequest)
        user = User(response.response.data)
    }
    
    public func updatePassword(request: UpdatePassword.Request) async throws {
        guard user != nil else { throw UserError.userNotFound }
        let request = UpdatePasswordDTO.Request(request)
        let apiRequest = UpdatePasswordAPI(request: request)
        _ = try await networkService.execute(request: apiRequest)
    }

    public func updateUserInfo(request: UpdateProfile.Request) async throws {
        guard user != nil else { throw UserError.userNotFound }
        let request = UpdateProfileDTO.Request(request)
        let apiRequest = UpdateProfileAPI(request: request)
        _ = try await networkService.execute(request: apiRequest)
        try await setup()
    }

    public func remove() {
        user = nil
    }
    
    public func deleteAccount() async throws {
        let apiRequest = DeleteAccountAPI()
        _ = try await networkService.execute(request: apiRequest)
    }
}
