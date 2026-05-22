//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 6.05.2024.
//

import SwiftUI

struct SwipeImageModifier: ViewModifier {
    var image: Image
    var text: String
    
    func body(content: Content) -> some View {
        if #available(iOS 16.0, *) {
            return Image(
                size: CGSize(width: 60, height: 43),
                label: Text(text).foregroundColor(.gray)
            ) { ctx in
                ctx.draw(
                    image,
                    at: CGPoint(x: 30, y: 0),
                    anchor: .top
                )
                ctx.draw(
                    Text(text).foregroundColor(.gray),
                    at: CGPoint(x: 30, y: 28),
                    anchor: .top
                )
            }
        }else {
            return image
        }
    }
}

public extension Image {
    func addText(_ text: String) -> some View {
        modifier(SwipeImageModifier(image: self, text: text))
    }
}
