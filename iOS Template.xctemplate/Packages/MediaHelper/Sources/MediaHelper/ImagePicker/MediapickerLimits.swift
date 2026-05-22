//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 9.05.2024.
//

import Foundation

public extension Data {
    static func getMbRepresented(value: Int) -> Int {
        let unit = 1024 * 1024
        return unit * value
    }
}

public struct MediaPickerLimits {
    public static let videoSizeValue: Int = 500
    public static let videoDuration: Double = 120
    public static let imageSizeValue: Int = 15
    public static let mediaCount: Int = 10
    
    public static let imageSize: Int = Data.getMbRepresented(value: imageSizeValue)
    public static let videoSize: Int = Data.getMbRepresented(value: videoSizeValue)
}
