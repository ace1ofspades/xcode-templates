//
//  AuthenticationManager.swift
//  
//
//  Created by Eren Bayrak on 2024-03-06.
//

import Foundation
import SwiftUI
import Combine
import GoogleSignIn

public class AuthenticationManager {
    
    static public let shared = AuthenticationManager()
    private init() {}
    
    public let authenticated = PassthroughSubject<Bool, Never>()
    
    public func isAuthenticated() -> Bool {
        Authentication.shared.token != nil
    }
    
    @MainActor
    public func signIn(token: Authentication.TokenResponse) {
        Authentication.shared.token = token
        authenticated.send(true)
    }
    
    @MainActor
    public func signIn(accessToken: String) {
        let token = Authentication.TokenResponse(accessToken: accessToken)
        Authentication.shared.token = token
        authenticated.send(true)
    }
    
    @MainActor
    public func refresh(token: Authentication.TokenResponse) {
        Authentication.shared.token = token
    }

    @MainActor
    public func signOut() {
        Authentication.shared.token = nil
    }
    
}
