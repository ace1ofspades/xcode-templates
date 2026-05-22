//
//  File.swift
//  
//
//  Created by Eren Bayrak on 2024-02-27.
//

import Foundation
import SwiftUI

public extension Color {
    static var error: Color {
        app(color: .Danger, tone: .Base)
    }
    
    static var error_light: Color {
        app(color: .Danger, tone: .t100)
    }
    
    static var success: Color {
        app(color: .Success, tone: .Base)
    }
    
    static var success_light: Color {
        app(color: .Success, tone: .t100)
    }
}
