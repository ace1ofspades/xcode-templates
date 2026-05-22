//
//  File.swift
//  
//
//  Created by Eren Bayrak on 2022-11-08.
//

import Foundation

struct UserDefaultsStorage: AuthenticationStoring {
    
    private let defaults = UserDefaults.standard
    
    func set(value: Any?, for key: String) {
        if let value = value {
            defaults.setValue(value, forKey: key)
        } else {
            defaults.removeObject(forKey: key)
        }
    }
    
    func get(value forKey: String) -> Any? {
        return defaults.object(forKey: forKey)
    }
    
    func clear() {}
}
