//
//  File.swift
//  
//
//  Created by Eren Bayrak on 2022-11-08.
//

import Foundation

extension Authentication {
    
    struct Storage {
        let storage: AuthenticationStoring
        
        init(
            storage: AuthenticationStoring = UserDefaultsStorage()
        ) {
            self.storage = storage
        }
        
        var token: TokenResponse? {
            get {
                guard let token = storage.get(value: Constants.token) as? Data,
                      let tokenModel = try? JSONDecoder().decode(TokenResponse.self, from: token) else {
                    return nil
                }
                
                return tokenModel
            } set {
                storage.set(value: try? JSONEncoder().encode(newValue), for: Constants.token)
                let val = Date().timeIntervalSince1970
                storage.set(value: val, for: Constants.tokenUpdateTime)
            }
        }
        
        public var tokenUpdateTime: Double? {
            get {
                guard let tokenUpdateTime = storage.get(value: Constants.tokenUpdateTime) as? Double else {
                    return nil
                }
                
                return tokenUpdateTime
            } set {
                storage.set(value: newValue, for: Constants.tokenUpdateTime)
            }
        }
        
        public var isExpired: Bool {
            guard let expiresIn = token?.expiresIn,
                  let tokenUpdateTime = tokenUpdateTime else { return false }
            
            let date = Date(timeIntervalSince1970: tokenUpdateTime)
            let range = Int(Date().timeIntervalSince(date))
            return range > expiresIn
        }
        
        var userId: String? {
            token?.userId
        }
        
        var authTime: Double? {
            token?.authTime
        }
        
        var email: String? {
            token?.email
        }
        
        var trackingId: String? {
            token?.trackingId
        }
        
        var userState: UserState {
            token?.userState ?? .guest
        }
    }
}
