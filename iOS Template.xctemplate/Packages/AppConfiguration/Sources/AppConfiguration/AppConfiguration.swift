// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

public class AppConfiguration {
    public var appOpened: Bool = false

    public static let shared = AppConfiguration()

    private init() { }

    public var appVersion: String {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as! String
    }

    public var appGroup: String {
        return Bundle.main.object(forInfoDictionaryKey: "APP_GROUP") as! String
    }

    public var partnerName: String {
        return Bundle.main.object(forInfoDictionaryKey: "PARTNER_NAME") as! String
    }

    public var urlScheme: String {
        let scheme = Bundle.main.object(forInfoDictionaryKey: "APP_URL_SCHEME") as! String
        return "\(scheme)://"
    }

    public var reCaptchaKey: String {
        return Bundle.main.object(forInfoDictionaryKey: "RECAPTCHA_KEY") as! String
    }

    public var environment: EnvironmentModel {
        if let savedEnvironment = UserDefaults.standard.getEnvironement() {
            return savedEnvironment
        } else if let env = Bundle.main.object(forInfoDictionaryKey: "ENVIRONMENT") as? String {
            if env == PresetEnvironments.stage.rawValue {
                return getEnvironmentByName(.stage)
            } else if env == PresetEnvironments.production.rawValue {
                return getEnvironmentByName(.production)
            }
        }
        return getEnvironmentByName(.stage)
    }

    public var isDevelopmentMode: Bool {
        return (Bundle.main.object(forInfoDictionaryKey: "DEVELOPMENT_MODE") as? NSString)?.boolValue ?? false
    }
}

extension AppConfiguration {
    public func getEnvironmentByName(_ name: PresetEnvironments) -> EnvironmentModel {
        let envs = getEnvironmentResources()
        let matchingEnvs = envs.filter { $0.name == name.rawValue }
        let selectedEnv = matchingEnvs.first
        UserDefaults.standard.saveEnvironment(selectedEnv!)
        return selectedEnv!
    }

    private func getEnvironmentResources() -> [EnvironmentModel] {
        if let path = Bundle.module.path(forResource: "environment", ofType: "json") {
            do {
                guard let jsonData = try? String(contentsOfFile: path, encoding: String.Encoding.utf8).data(using: .utf8) else { return [] }
                if let environments: [EnvironmentModel] = unserializeResponse(data: jsonData) {
                    return environments
                }
                return []
            }
        }
        return []
    }

    private func unserializeResponse<T>(data: Data?) -> T? where T: Decodable {
        guard let data = data else { return nil }
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            return nil
        }
    }
}
