//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 20.03.2024.
//

import SwiftUI


struct CornerRadius: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    init(radius: CGFloat, corners: UIRectCorner) {
        self.radius = radius
        self.corners = corners
    }

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}


public extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(CornerRadius(radius: radius, corners: corners))
    }
}
