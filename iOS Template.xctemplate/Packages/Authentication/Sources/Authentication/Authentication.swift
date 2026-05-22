
import Foundation

public class Authentication {
    
    public static let shared = Authentication()
    var storage = Storage()
    
    public var token: TokenResponse? {
        get {
            return storage.token
        } set {
            storage.token = newValue
        }
    }
    
    public var trackingId: String? {
        storage.trackingId
    }
    
    public var userId: String? {
        storage.userId
    }
    
    public var authTime: Double? {
        storage.authTime
    }
    
    public var email: String? {
        storage.email
    }
    
    public var userState: UserState {
        storage.userState
    }
    
    public func clear() {
        storage.storage.clear()
    }
    
    public var isExpired: Bool {
        storage.isExpired
    }
}
