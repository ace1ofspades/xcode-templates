//
//  NetworkService.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

// MARK: NetworkResponse

public struct NetworkResponse<T: Decodable>: Decodable {
    public let response: T
    public let headers: [String: String]?
}

// MARK: BaseResponse

public struct BaseResponse<T: Decodable>: Decodable {
    public let success: Bool
    public let data: T
}

// MARK: NetworkService

public protocol NetworkService {
    func execute<T: Decodable>(request: RequestProviding) async throws -> NetworkResponse<T>
    func execute(request: RequestProviding) async throws -> NetworkResponse<Int>
    func upload<T: Decodable>(request: RequestProviding, fileUrl: URL?) async throws -> NetworkResponse<T>
    func upload(request: RequestProviding, fileUrl: URL?) async throws -> NetworkResponse<Int>
}
