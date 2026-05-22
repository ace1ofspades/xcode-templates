//
//  LinkedText.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 13.03.2025.
//

import SwiftUI

public struct LinkedText {
    public var link: String?
    var text: String
    var color: Color
    
    public init(link: String?, text: String, color: Color = Color(.link)) {
        self.link = link
        self.text = text
        self.color = color
    }
}
