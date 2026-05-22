//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 26.02.2024.
//

import SwiftUI


extension Image {
    public init(name: String) {
        self.init(name, bundle: .module)
    }
    public init(asset: ImageAssets) {
        self.init(asset.name, bundle: .module)
    }
}

extension UIImage {
    public convenience init(name: String) {
        self.init(named: name, in: .module, compatibleWith: .current)!
    }
    public convenience init(asset: ImageAssets) {
        self.init(named: asset.name, in: .module, compatibleWith: .current)!
    }
}
