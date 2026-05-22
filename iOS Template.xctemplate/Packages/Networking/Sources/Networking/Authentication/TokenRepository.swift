//
//  TokenRepository.swift
//
//
//  Created by Eren Bayrak on 2024-03-04.
//

import AppConfiguration
import Authentication
import Foundation

public protocol TokenRepositoryProtocol {
    func register(_ request: Register.Request) async throws -> Register.Response

    func externalAuth(_ request: ExternalAuth.Request) async throws
    func login(_ request: AuthLogin.Request) async throws -> AuthLogin.Response

    func activateCode(_ request: ActivateCode.Request) async throws
    func verifyCode(_ request: VerifyCode.Request) async throws

    func resendActivationCode(_ request: ResendActivateCode.Request) async throws -> ResendActivateCode.Response
    func resendVerificationCode(_ request: ResendVerifyCode.Request) async throws -> ResendVerifyCode.Response

    func sendForgetPassword(_ request: ForgetPasswordSend.Request) async throws -> ForgetPasswordSend.Response
    func confirmForgetPassword(_ request: ForgetPasswordConfirm.Request) async throws
    func changePassword(_ request: ChangePassword.Request) async throws

    func getGoogleCredentials() async throws -> ExternalAuth.Request
    func getAppleCredentials() async throws -> ExternalAuth.Request
}

public class TokenRepository: TokenRepositoryProtocol {
    public static let shared = TokenRepository()

    let networkService: NetworkService
    let externalAuthController: ExternalAuthController

    public init(
        networkService: NetworkService = AlamofireNetworkService(),
        externalAuthController: ExternalAuthController = DefaultExternalAuthController()
    ) {
        self.networkService = networkService
        self.externalAuthController = externalAuthController
    }

    public func register(_ request: Register.Request) async throws -> Register.Response {
        let request = RegisterDTO.Request(request)
        let apiRequest = RegisterAPI(request: request)
        let response: NetworkResponse<RegisterDTO.Response> = try await networkService.execute(request: apiRequest)
        return Register.Response(response.response.data)
    }

    public func externalAuth(_ request: ExternalAuth.Request) async throws {
        let request = ExternalAuthDTO.Request(request)
        let apiRequest = ExternalAuthAPI(request: request)
        let response: NetworkResponse<ExternalAuthDTO.Response> = try await networkService.execute(request: apiRequest)

        await AuthenticationManager.shared.signIn(accessToken: response.response.data.token)
    }

    public func login(_ request: AuthLogin.Request) async throws -> AuthLogin.Response {
        let request = AuthLoginDTO.Request(request)
        let apiRequest = AuthAPI(request: request)
        let response: NetworkResponse<AuthLoginDTO.Response> = try await networkService.execute(request: apiRequest)
        return AuthLogin.Response(response.response.data)
    }

    public func activateCode(_ request: ActivateCode.Request) async throws {
        let request = ActivateCodeDTO.Request(request)
        let apiRequest = ActivateCodeAPI(request: request)
        let response: NetworkResponse<ActivateCodeDTO.Response> = try await networkService.execute(request: apiRequest)

        await AuthenticationManager.shared.signIn(accessToken: response.response.data.accessToken)
    }

    public func verifyCode(_ request: VerifyCode.Request) async throws {
        let request = VerifyCodeDTO.Request(request)
        let apiRequest = VerifyCodeAPI(request: request)
        let response: NetworkResponse<VerifyCodeDTO.Response> = try await networkService.execute(request: apiRequest)

        await AuthenticationManager.shared.signIn(accessToken: response.response.data.accessToken)
    }

    public func resendActivationCode(_ request: ResendActivateCode.Request) async throws -> ResendActivateCode.Response {
        let request = ResendActivateCodeDTO.Request(request)
        let apiRequest = ResendActivateCodeAPI(request: request)
        let response: NetworkResponse<ResendActivateCodeDTO.Response> = try await networkService.execute(request: apiRequest)
        return ResendActivateCode.Response(response.response.data)
    }

    public func resendVerificationCode(_ request: ResendVerifyCode.Request) async throws -> ResendVerifyCode.Response {
        let request = ResendVerifyCodeDTO.Request(request)
        let apiRequest = ResendVerifyCodeAPI(request: request)
        let response: NetworkResponse<ResendVerifyCodeDTO.Response> = try await networkService.execute(request: apiRequest)
        return ResendVerifyCode.Response(response.response.data)
    }

    public func sendForgetPassword(_ request: ForgetPasswordSend.Request) async throws -> ForgetPasswordSend.Response {
        let request = ForgetPasswordSendDTO.Request(request)
        let apiRequest = ForgetPasswordSendAPI(request: request)
        let response: NetworkResponse<ForgetPasswordSendDTO.Response> = try await networkService.execute(request: apiRequest)
        return ForgetPasswordSend.Response(response.response.data)
    }

    public func confirmForgetPassword(_ request: ForgetPasswordConfirm.Request) async throws {
        let request = ForgetPasswordConfirmDTO.Request(request)
        let apiRequest = ForgetPasswordConfirmAPI(request: request)
        _ = try await networkService.execute(request: apiRequest)
    }

    public func changePassword(_ request: ChangePassword.Request) async throws {
        let request = ChangePasswordDTO.Request(request)
        let apiRequest = ChangePasswordAPI(request: request)
        _ = try await networkService.execute(request: apiRequest)
    }

    public func getGoogleCredentials() async throws -> ExternalAuth.Request {
        let credential = try await externalAuthController.getGoogleCredentials()
        guard let idToken = credential.user.idToken?.tokenString else {
            throw DefaultExternalAuthController.AuthError.missingIdentityToken
        }
        return ExternalAuth.Request(
            provider: .google,
            idToken: idToken,
            firstName: credential.user.profile?.givenName,
            lastName: credential.user.profile?.familyName
        )
    }

    public func getAppleCredentials() async throws -> ExternalAuth.Request {
        let credential = try await externalAuthController.getAppleCredentials()
        guard let identityToken = credential.identityToken,
              let idToken = String(data: identityToken, encoding: .utf8) else {
            throw DefaultExternalAuthController.AuthError.missingIdentityToken
        }
        return ExternalAuth.Request(
            provider: .apple,
            idToken: idToken,
            firstName: credential.fullName?.givenName,
            lastName: credential.fullName?.familyName
        )
    }
}
