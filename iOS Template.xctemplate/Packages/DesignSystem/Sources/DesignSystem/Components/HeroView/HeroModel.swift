//
//  HeroComponentModel.swift
//
//
//  Created by Yusuf Tekin on 2.04.2024.
//

import Foundation

// MARK: - HeroComponentModel

public struct HeroModel {
    var id: String = UUID().uuidString
    public var sliderList: [Data]

    public init(sliderList: [Data]) {
        self.sliderList = sliderList
    }

    public struct Data: Identifiable {
        public var id: String = UUID().uuidString
        var imageUrl: URL?
        public var mobileImageUrl: URL?
        public var url: URL?
        public var isExternal: Bool
        var order: Int

        public init(imageUrl: URL? = nil, mobileImageUrl: URL? = nil, url: URL? = nil, isExternal: Bool, order: Int) {
            self.imageUrl = imageUrl
            self.mobileImageUrl = mobileImageUrl
            self.url = url
            self.isExternal = isExternal
            self.order = order
        }
    }
}

public extension HeroModel {
    /// create default HeroComponentModel
    static var `default`: Self {
        return Self(sliderList: [])
    }
}
