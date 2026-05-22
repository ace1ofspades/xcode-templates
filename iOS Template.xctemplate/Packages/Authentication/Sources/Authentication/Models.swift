//
//  File.swift
//
//
//  Created by Eren Bayrak on 2022-11-08.
//

import Foundation

extension Authentication {
    public enum UserState: Int {
        case guest
        case login
    }

    public enum Provider: String {
        case apple = "Apple"
        case google = "Google"
    }

    public struct TokenResponse: Codable {
        // MARK: - Constants

        private static let TRACKING_ID = "tracking_id"
        private static let USER_ID = "user_id"
        private static let AUTH_TIME = "auth_time"
        private static let EMAIL_ID = "email"
        private static let AMR = "amr"
        private static let ANONYMOUS = "anonymous"

        public var accessToken: String
        let expiresIn: Int?

        let userId: String?
        let authTime: Double?
        let email: String?
        let trackingId: String?

        let userState: UserState

        enum CodingKeys: String, CodingKey {
            case accessToken = "access_token"
            case expiresIn = "expires_in"
        }
        
        public init(accessToken: String) {
            self.accessToken = accessToken
            expiresIn = nil
            
            authTime = Self.parseToken(for: Self.AUTH_TIME, in: accessToken)
            userId = Self.parseToken(for: Self.USER_ID, in: accessToken)
            email = Self.parseToken(for: Self.EMAIL_ID, in: accessToken)
            trackingId = Self.parseToken(for: Self.TRACKING_ID, in: accessToken)
            
            let amr: [String] = Self.parseToken(for: Self.AMR, in: accessToken) ?? []
            userState = amr.isEmpty || amr.contains(Self.ANONYMOUS) ? .guest : .login
        }

        public init(from decoder: Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            accessToken = try values.decode(String.self, forKey: .accessToken)
            expiresIn = try values.decodeIfPresent(Int.self, forKey: .expiresIn)

            authTime = Self.parseToken(for: Self.AUTH_TIME, in: accessToken)
            userId = Self.parseToken(for: Self.USER_ID, in: accessToken)
            email = Self.parseToken(for: Self.EMAIL_ID, in: accessToken)
            trackingId = Self.parseToken(for: Self.TRACKING_ID, in: accessToken)

            let amr: [String] = Self.parseToken(for: Self.AMR, in: accessToken) ?? []
            userState = amr.isEmpty || amr.contains(Self.ANONYMOUS) ? .guest : .login
        }

        private static func parseToken<T>(for key: String, in accessToken: String?) -> T? {
            do {
                guard let accessToken = accessToken else {
                    return nil
                }

                let jwt = try DecodedJWT(jwt: accessToken)
                let value = jwt[key].rawValue as? T
                return value
            } catch {
                return nil
            }
        }
    }
}
