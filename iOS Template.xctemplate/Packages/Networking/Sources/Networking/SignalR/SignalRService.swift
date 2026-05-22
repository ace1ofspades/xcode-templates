//
//  File.swift
//
//
//  Created by Yusuf Tekin on 1.08.2024.
//

import AppConfiguration
import Authentication
import Foundation
import SignalRClient

public class SignalRService {
    var connection: HubConnection
    var delegate = SignalRDelegate()

    public init?(_ onConnected: (() -> Void)? = nil) {
        guard let url = URL(string: String(format: "%@/hubs/conversation", BaseUrl.webSocketURL)) else { return nil }
        guard let token = Authentication.shared.token?.accessToken else { return nil }

        var options = HubConnectionBuilder(url: url)
            .withHttpConnectionOptions(configureHttpOptions: { options in
                options.accessTokenProvider = {
                    token
                }
                options.skipNegotiation = true
            })
            .withAutoReconnect()

        if AppConfiguration.shared.isDevelopmentMode {
            options = options.withLogging(minLogLevel: .debug)
        }

        connection = options.build()

        delegate.onConnected = onConnected
        connection.delegate = delegate
        connection.start()
    }
}

public extension SignalRService {
    func removeSubscriptions() {
        connection.stop()
    }

    func recieveMessage<T: Decodable>(method: String, type: T.Type, completion: @escaping (_ model: T) -> Void) {
        connection.on(method: method) { (response: T) in
            completion(response)
        }
    }

    func recieveMessage<T1: Decodable, T2: Decodable>(method: String, type: (T1, T2).Type, completion: @escaping (_ t1: T1, _ t2: T2) -> Void) {
        connection.on(method: method) { (r1: T1, r2: T2) in
            completion(r1, r2)
        }
    }

    func recieveMessage<T1: Decodable, T2: Decodable, T3: Decodable>(method: String, type: (T1, T2, T3).Type, completion: @escaping (_ t1: T1, _ t2: T2, _ t3: T3) -> Void) {
        connection.on(method: method) { (r1: T1, r2: T2, r3: T3) in
            completion(r1, r2, r3)
        }
    }

    func recieveMessage<T1: Decodable, T2: Decodable, T3: Decodable, T4: Decodable>(method: String, type: (T1, T2, T3, T4).Type, completion: @escaping (_ t1: T1, _ t2: T2, _ t3: T3, _ t4: T4) -> Void) {
        connection.on(method: method) { (r1: T1, r2: T2, r3: T3, r4: T4) in
            completion(r1, r2, r3, r4)
        }
    }

    func getConversations(count: Int = 3) {
        guard count > 0 else { return }
        guard let _ = Authentication.shared.token?.accessToken else { return }
        connection.send(method: "GetConversations") { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 1) { [weak self] in
                    guard let self else { return }
                    self.getConversations(count: count - 1)
                }
            }
        }
    }

    func getConversationId(userId: String, count: Int = 3) {
        guard count > 0 else { return }
        guard let _ = Authentication.shared.token?.accessToken else { return }
        connection.send(method: "GetConversationByAccountId", userId) { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 1) { [weak self] in
                    guard let self else { return }
                    self.getConversationId(userId: userId, count: count - 1)
                }
            }
        }
    }

    func getConversation(conversationId: String, startDate: String, endDate: String, count: Int = 3) {
        guard count > 0 else { return }
        guard let _ = Authentication.shared.token?.accessToken else { return }
        connection.invoke(method: "GetConversation", conversationId, startDate, endDate) { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.4) { [weak self] in
                    guard let self else { return }
                    getConversation(conversationId: conversationId, startDate: startDate, endDate: endDate, count: count - 1)
                }
            }
        }
    }

    func markAsRead(messageId: String, count: Int = 3) {
        guard count > 0 else { return }
        guard let _ = Authentication.shared.token?.accessToken else { return }
        connection.invoke(method: "MarkAsRead", messageId) { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.4) { [weak self] in
                    guard let self else { return }
                    self.markAsRead(messageId: messageId, count: count - 1)
                }
            }
        }
    }

    func deleteConversation(conversationId: String, count: Int = 3) {
        guard count > 0 else { return }
        guard let _ = Authentication.shared.token?.accessToken else { return }
        connection.invoke(method: "DeleteConversation", conversationId) { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.4) { [weak self] in
                    guard let self else { return }
                    self.deleteConversation(conversationId: conversationId, count: count - 1)
                }
            }
        }
    }

    func complain(conversationId: String, reason: String, count: Int = 3) {
        guard count > 0 else { return }
        guard let _ = Authentication.shared.token?.accessToken else { return }
        connection.invoke(method: "Complain", conversationId, reason) { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.4) { [weak self] in
                    guard let self else { return }
                    self.complain(conversationId: conversationId, reason: reason, count: count - 1)
                }
            }
        }
    }

    func sendMessage(to: String, message: String, count: Int = 3) {
        guard let _ = Authentication.shared.token?.accessToken else { return }
        guard count > 0 else { return }
        connection.invoke(method: "SendMessage", to, message) { error in
            if error != nil {
                DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.4) { [weak self] in
                    guard let self else { return }
                    self.sendMessage(to: to, message: message, count: count - 1)
                }
            }
        }
    }
}
