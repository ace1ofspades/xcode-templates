//
//  LoaderEnvironmentKey.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 29.01.2025.
//

import SwiftUI

public struct LoaderEnvironmentKey: EnvironmentKey {
    public static let defaultValue: Bool = false
}

extension EnvironmentValues {
    public var isLoading: Bool {
        get { self[LoaderEnvironmentKey.self] }
        set { self[LoaderEnvironmentKey.self] = newValue }
    }
}

public extension View {
    func isLoading(_ value: Bool) -> some View {
        environment(\.isLoading, value)
    }
}
