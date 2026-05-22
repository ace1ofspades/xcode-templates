//
//  TabModel.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//


import SwiftUI

public protocol ToolbarItemModel: Identifiable & Equatable where ID: Hashable {
    var id: Self.ID { get }
    var name: String { get }
    var isDropdown: Bool { get }
}

public extension ToolbarItemModel {
    var isDropdown: Bool { false }
}
