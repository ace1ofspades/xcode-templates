//
//  AuthenticationStoring.swift
//  
//
//  Created by Eren Bayrak on 2022-11-08.
//

import Foundation

protocol AuthenticationStoring {
    func set(value: Any?, for key: String)
    func get(value forKey: String) -> Any?
    func clear()
}
