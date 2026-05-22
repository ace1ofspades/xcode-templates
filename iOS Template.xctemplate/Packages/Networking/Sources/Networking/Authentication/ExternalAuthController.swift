//
//  ExternalAuthController.swift
//  Networking
//
//  Created by Yusuf Tekin on 11.03.2025.
//

import Authentication
import AuthenticationServices
import GoogleSignIn

public protocol ExternalAuthController: ASAuthorizationControllerDelegate {
    func getGoogleCredentials() async throws -> GIDSignInResult
    func getAppleCredentials() async throws -> ASAuthorizationAppleIDCredential
    func signOut()
}

public class DefaultExternalAuthController: NSObject, ExternalAuthController {
    private var currentNonce: String?
    private var continuation: CheckedContinuation<ASAuthorizationAppleIDCredential, Error>?

    enum AuthError: Error {
        case invalidState
        case missingCredential
        case missingIdentityToken
        case invalidTokenEncoding
        case noRootViewController
        case missingCredentials
    }

    public func getGoogleCredentials() async throws -> GIDSignInResult {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = scene.windows.first else {
            throw AuthError.noRootViewController
        }

        // En üstteki aktif view controller'ı bulalım
        var topViewController = window.rootViewController
        while let presentedViewController = topViewController?.presentedViewController {
            topViewController = presentedViewController
        }

        // Navigation controller varsa, en üstteki view controller'ı alalım
        if let navigationController = topViewController as? UINavigationController {
            topViewController = navigationController.visibleViewController
        }

        // Tab controller varsa, seçili view controller'ı alalım
        if let tabController = topViewController as? UITabBarController {
            topViewController = tabController.selectedViewController
        }

        guard let presentingViewController = topViewController else {
            throw AuthError.noRootViewController
        }

        return try await GIDSignIn.sharedInstance.signIn(withPresenting: presentingViewController)
    }

    public func getAppleCredentials() async throws -> ASAuthorizationAppleIDCredential {
        return try await withCheckedThrowingContinuation { continuation in
            self.continuation = continuation

            // Set up nonce for validation
            currentNonce = UUID().uuidString

            // Create Apple ID request
            let request = ASAuthorizationAppleIDProvider().createRequest()
            request.requestedScopes = [.fullName, .email]
            request.nonce = currentNonce

            // Set up controller
            let controller = ASAuthorizationController(authorizationRequests: [request])
            controller.delegate = self
            controller.performRequests()
        }
    }

    @MainActor
    public func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        guard let continuation = continuation else { return }

        // Validate the nonce
        guard currentNonce != nil else {
            continuation.resume(throwing: AuthError.invalidState)
            self.continuation = nil
            return
        }

        // Get the Apple ID credential
        guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential else {
            continuation.resume(throwing: AuthError.missingCredential)
            self.continuation = nil
            return
        }

        // Validate identity token
        guard let appleIDToken = appleIDCredential.identityToken else {
            continuation.resume(throwing: AuthError.missingIdentityToken)
            self.continuation = nil
            return
        }
        UserDefaults.standard.set(appleIDToken, forKey: "appleUserID")

        guard String(data: appleIDToken, encoding: .utf8) != nil else {
            continuation.resume(throwing: AuthError.invalidTokenEncoding)
            self.continuation = nil
            return
        }

        // Return the credential
        continuation.resume(returning: appleIDCredential)
        self.continuation = nil
    }

    public func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        continuation?.resume(throwing: error)
        continuation = nil
    }

    public func signOut() {
        GIDSignIn.sharedInstance.signOut()
        // Revoke Apple Sign In credentials
        let appleIDProvider = ASAuthorizationAppleIDProvider()
        // Here you would use the userID that you stored when the user signed in
        let userID = UserDefaults.standard.string(forKey: "appleUserID") ?? ""

        appleIDProvider.getCredentialState(forUserID: userID) { credentialState, _ in
            switch credentialState {
            case .authorized:
                // The Apple ID credential is valid
                // Clear local credentials

                UserDefaults.standard.removeObject(forKey: "appleUserID")
                UserDefaults.standard.removeObject(forKey: "appleEmail")

            case .revoked, .notFound:
                // Handle appropriately
                print("Credential state: revoked or not found")

            default:
                break
            }
        }
        AuthenticationManager.shared.signOut()
    }
}
