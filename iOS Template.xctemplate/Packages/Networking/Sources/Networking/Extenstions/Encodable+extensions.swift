//
//  Encodable+extensions.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

public extension Encodable {
    func asDictionary() -> [String: Any] {
        guard let data = try? JSONEncoder().encode(self), let dictionary = try? JSONSerialization.jsonObject(with: data, options: .allowFragments) as? [String: Any] else {
            fatalError()
        }
        return dictionary
    }

    func asStringDictionary() -> [String: String] {
        let dictionary = asDictionary()
        return dictionary.reduce(into: [String: String]()) { partialResult, item in
            partialResult[item.key] = String(describing: item.value)
        }
    }

    func asStringArrayDictionary() -> [String: [String]] {
        guard let data = try? JSONEncoder().encode(self), let dictionary = try? JSONSerialization.jsonObject(with: data, options: .allowFragments) as? [String: [String]] else {
            fatalError()
        }
        return dictionary
    }

    var dataString: String? {
        guard let data = try? JSONEncoder().encode(self) else { return nil }
        let dataString = String(data: data, encoding: .utf8)
        return dataString
    }
}
