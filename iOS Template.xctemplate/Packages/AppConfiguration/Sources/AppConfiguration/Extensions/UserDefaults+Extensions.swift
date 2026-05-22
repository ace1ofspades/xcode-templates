//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-06-12.
//

import Combine
import Foundation
import UIKit

extension UserDefaults {
    public struct Constant {
        struct Environment {
            static let key = "networkEnvironment"
        }
    }

    /// save the environment econded to the user default
    /// - Parameters:
    ///   - environment: the environment selected by the user
    func saveEnvironment(_ environment: EnvironmentModel) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(environment) {
            set(encoded, forKey: Constant.Environment.key)
            synchronize()
        }
    }

    /// get and decode the environemt that the user selected previously.
    func getEnvironement() -> EnvironmentModel? {
        if let savedEnvironment = object(forKey: Constant.Environment.key) as? Data {
            let decoder = JSONDecoder()
            if let loadedEnvironment = try? decoder.decode(EnvironmentModel.self, from: savedEnvironment) {
                return loadedEnvironment
            }
        }
        return nil
    }

    public func publisher(for key: String) -> AnyPublisher<Any?, Never> {
        NotificationCenter.default.publisher(for: UserDefaults.didChangeNotification, object: self)
            .map { _ in self.value(forKey: key) }
            .eraseToAnyPublisher()
    }
}
