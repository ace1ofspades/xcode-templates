//
//  DragRelocateDelegate.swift
//
//
//  Created by Yusuf Tekin on 11.03.2024.
//

import SwiftUI

public struct DragRelocateDelegate: DropDelegate {
    public let item: MediaAsset
    @Binding public var listData: [MediaAsset]
    @Binding public var current: MediaAsset?

    public init(
        item: MediaAsset,
        listData: Binding<[MediaAsset]>,
        current: Binding<MediaAsset?>
    ) {
        self.item = item
        _listData = listData
        _current = current
    }

    public func dropEntered(info: DropInfo) {
        if item != current {
            let from = listData.firstIndex(of: current!)!
            let to = listData.firstIndex(of: item)!
            if listData[to].identifier != current!.identifier {
                listData.move(fromOffsets: IndexSet(integer: from),
                              toOffset: to > from ? to + 1 : to)
            }
        }
    }

    public func dropUpdated(info: DropInfo) -> DropProposal? {
        return DropProposal(operation: .move)
    }

    public func performDrop(info: DropInfo) -> Bool {
        current = nil
        return true
    }
}
