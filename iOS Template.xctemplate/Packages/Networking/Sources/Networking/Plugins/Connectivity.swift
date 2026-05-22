//
//  Connectivity.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//
import Alamofire

class Connectivity {
    class func isConnectedToInternet() -> Bool {
        NetworkReachabilityManager(host: "www.google.com")!.isReachable
    }
}
