//
//  File.swift
//
//
//  Created by Yusuf Tekin on 1.08.2024.
//

import Foundation
import SignalRClient

class SignalRDelegate: NSObject, HubConnectionDelegate {
    public var connected: Bool = false

    var onConnected: (() -> Void)?

    public func connectionDidOpen(hubConnection: SignalRClient.HubConnection) {
        print(hubConnection.connectionId ?? "No Connection Id")
        connected = true
        onConnected?()
    }

    public func connectionDidFailToOpen(error: Error) {
        print(error.localizedDescription)
        connected = false
    }

    public func connectionDidClose(error: Error?) {
        print(error?.localizedDescription ?? "No Description")
        connected = false
    }

    func connectionDidReconnect() {
        print("connected")
        connected = true
    }

    func connectionWillReconnect(error: Error) {
        print(error.localizedDescription)
        connected = false
    }
}
