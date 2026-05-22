//
//  DeleteAccountAPI.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 18.03.2025.
//



import Foundation
import Networking

struct DeleteAccountAPI: RequestProviding {
    var baseURL: URL { BaseUrl.api.url }
    var method: String { HTTPMethod.delete.rawValue }
    var path: String { "Account" }
    
    init() {}
}
