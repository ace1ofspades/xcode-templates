//
//  File.swift
//
//
//  Created by Muhammet Teymur on 7.08.2024.
//

import SwiftUI

// MARK: - SegmentedView

public struct SegmentedView: View {
    @Binding var selectedSegmentIndex: Int
    var segments: [String] = []

    public init(selectedSegmentIndex: Binding<Int>, segments: [String]) {
        _selectedSegmentIndex = selectedSegmentIndex
        self.segments = segments
    }

    public var body: some View {
        Picker("", selection: $selectedSegmentIndex) {
            ForEach(segments.indices, id: \.hashValue) { index in
                Text(segments[index])
                    .font(.inter(13).weight(selectedSegmentIndex == index ? .semibold : .regular))
                    .foregroundColor(
                        selectedSegmentIndex == index ? Color.white : Color.Brand.blue.opacity(0.56)
                    )
                    .tag(index)
            }
        }
        .pickerStyle(.segmented)
    }
}
