//
//  File.swift
//
//
//  Created by Yusuf Tekin on 9.05.2024.
//

import SwiftUI

struct DownwardDragGesture: Gesture {
    var onDrag: (DragGesture.Value) -> Void
    var body: some Gesture {
        DragGesture(minimumDistance: 100)
            .onChanged(onDrag)
            .onEnded { value in
                let velocity = value.predictedEndLocation.y - value.location.y
                if velocity > 0 {
                    onDrag(value)
                }
            }
    }
}
