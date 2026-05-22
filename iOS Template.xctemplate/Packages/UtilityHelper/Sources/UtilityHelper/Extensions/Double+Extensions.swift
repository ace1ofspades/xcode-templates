//
//  File.swift
//
//
//  Created by Yusuf Tekin on 25.03.2024.
//

import SwiftUI

public extension Double {
    var priceFormatter: PriceFormatter {
        PriceFormatter(self)
    }
    var doubleFormatter: DoubleFormatter {
        DoubleFormatter(self)
    }
}
