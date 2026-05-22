//
//  File 2.swift
//
//
//  Created by Yusuf Tekin on 4.03.2024.
//

import SwiftUI

public struct DialogBubble: Shape {
    var cornerRadius: CGFloat = 25
    var arrowStart: CGFloat = 36
    var arrowWidth: CGFloat = 6
    var arrowHeight: CGFloat = 4

    public func path(in rect: CGRect) -> Path {
        var path = Path()

        // Başlangıç noktası
        let startPoint = CGPoint(x: rect.minX, y: rect.maxY - cornerRadius)
        // Baloncuk şekli
        path.move(to: startPoint)
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + cornerRadius))
        path.addArc(center: CGPoint(x: rect.minX + cornerRadius, y: rect.minY + cornerRadius), radius: cornerRadius, startAngle: Angle(degrees: 180), endAngle: Angle(degrees: 270), clockwise: false)
        path.addLine(to: CGPoint(x: rect.maxX - cornerRadius, y: rect.minY))
        path.addArc(center: CGPoint(x: rect.maxX - cornerRadius, y: rect.minY + cornerRadius), radius: cornerRadius, startAngle: Angle(degrees: 270), endAngle: Angle(degrees: 0), clockwise: false)
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - cornerRadius))
        path.addArc(center: CGPoint(x: rect.maxX - cornerRadius, y: rect.maxY - cornerRadius), radius: cornerRadius, startAngle: Angle(degrees: 0), endAngle: Angle(degrees: 90), clockwise: false)

        path.addLine(to: CGPoint(x: rect.maxX - cornerRadius - arrowStart, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX - cornerRadius - arrowStart - arrowWidth, y: rect.maxY + arrowHeight))
        path.addLine(to: CGPoint(x: rect.maxX - cornerRadius - arrowStart - (arrowWidth * 2), y: rect.maxY))

        path.addLine(to: CGPoint(x: rect.minX + cornerRadius, y: rect.maxY))

        path.addArc(center: CGPoint(x: rect.minX + cornerRadius, y: rect.maxY - cornerRadius), radius: cornerRadius, startAngle: Angle(degrees: 90), endAngle: Angle(degrees: 180), clockwise: false)

        return path
    }
}
