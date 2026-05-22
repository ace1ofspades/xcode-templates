//
//  AlamofireNetworkService.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Alamofire
import Foundation

public class AlamofireNetworkService: NetworkService {
    public init() {}

    /// A session object to manage and configure requests.
    let session: Session = {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 60
        let interceptor = AuthenticationInterceptor(plugins: PluginBuilder.buildAllPlugins())
        return Session(configuration: configuration, interceptor: interceptor)
    }()

    /// An instance of the API error handler.
    let errorHandler = APIErrorHandler()

    /// Execute the API request using the async/await pattern.
    /// - Parameter request: The API request to execute.
    /// - Returns: A decodable type containing the data.
    /// - Throws: An error if the request fails.
    public func execute<T: Decodable>(request: RequestProviding) async throws -> NetworkResponse<T> {
        let urlRequest = try request.asUrlRequest()
        let request = session.request(urlRequest)

        return try await withCheckedThrowingContinuation { continuation in
            request.responseDecodable(of: T.self) { [weak self] response in
                switch response.result {
                case let .success(data):
                    let networkResponse = NetworkResponse(
                        response: data,
                        headers: response.response?.headers.dictionary
                    )
                    continuation.resume(returning: networkResponse)
                case let .failure(failure):
                    print(failure)
                    let error = self?.errorHandler.handleError(
                        data: response.data,
                        statusCode: response.response?.statusCode,
                        failure: failure
                    )
                    continuation.resume(throwing: error ?? PresentableError())
                }
            }.validate()
        }
    }

    /// Execute the API request using the async/await pattern.
    /// - Parameter request: The API request to execute.
    /// - Returns: The response code of the request
    /// - Throws: An error if the request fails.

    @discardableResult
    public func execute(request: RequestProviding) async throws -> NetworkResponse<Int> {
        let urlRequest = try request.asUrlRequest()
        let request = session.request(urlRequest)

        return try await withCheckedThrowingContinuation { continuation in
            request.response { [weak self] response in
                switch response.result {
                case .success:
                    let networkResponse = NetworkResponse(
                        response: response.response?.statusCode ?? 200,
                        headers: response.response?.headers.dictionary
                    )
                    continuation.resume(returning: networkResponse)
                case let .failure(failure):
                    print(failure)
                    let error = self?.errorHandler.handleError(
                        data: response.data,
                        statusCode: response.response?.statusCode,
                        failure: failure
                    )
                    continuation.resume(throwing: error ?? PresentableError())
                }
            }.validate()
        }
    }

    public func upload<T: Decodable>(request: RequestProviding, fileUrl: URL?) async throws -> NetworkResponse<T> {
        let url = request.baseURL.appendingPathComponent(request.path)
        let fileUrl = try await MediaExport.export(url: fileUrl)

        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 0
        let interceptor = AuthenticationInterceptor(plugins: PluginBuilder.buildAllPlugins())
        let session = Session(configuration: configuration, interceptor: interceptor)
        let request = session.upload(multipartFormData: { multipartFormData in
            for (key, value) in request.formParameters ?? [:] {
                multipartFormData.append(value, withName: key)
            }
            multipartFormData.append(fileUrl, withName: "file")
        }, to: url, method: Alamofire.HTTPMethod(rawValue: request.method))

        return try await withCheckedThrowingContinuation { continuation in
            request.responseDecodable(of: T.self) { [weak self] response in
                switch response.result {
                case let .success(data):
                    let networkResponse = NetworkResponse(
                        response: data,
                        headers: response.response?.headers.dictionary
                    )
                    continuation.resume(returning: networkResponse)
                case let .failure(failure):
                    let error = self?.errorHandler.handleError(
                        data: response.data,
                        statusCode: response.response?.statusCode,
                        failure: failure
                    )
                    continuation.resume(throwing: error ?? PresentableError())
                }
            }.validate()
        }
    }

    public func upload(request: RequestProviding, fileUrl: URL?) async throws -> NetworkResponse<Int> {
        let url = request.baseURL.appendingPathComponent(request.path)
        let fileUrl = try await MediaExport.export(url: fileUrl)

        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 0
        let interceptor = AuthenticationInterceptor(plugins: PluginBuilder.buildAllPlugins())
        let session = Session(configuration: configuration, interceptor: interceptor)

        let request = session.upload(multipartFormData: { multipartFormData in
            for (key, value) in request.formParameters ?? [:] {
                multipartFormData.append(value, withName: key)
            }
            multipartFormData.append(fileUrl, withName: "file")
        }, to: url, method: Alamofire.HTTPMethod(rawValue: request.method))

        return try await withCheckedThrowingContinuation { continuation in
            request.response { [weak self] response in
                switch response.result {
                case .success:
                    let networkResponse = NetworkResponse(
                        response: response.response?.statusCode ?? 200,
                        headers: response.response?.headers.dictionary
                    )
                    continuation.resume(returning: networkResponse)
                case let .failure(failure):
                    let error = self?.errorHandler.handleError(
                        data: response.data,
                        statusCode: response.response?.statusCode,
                        failure: failure
                    )
                    continuation.resume(throwing: error ?? PresentableError())
                }
            }.validate()
        }
    }
}
