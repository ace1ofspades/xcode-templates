//
//  File.swift
//
//
//  Created by Yusuf Tekin on 13.05.2024.
//

import SwiftUI

public protocol PickerListViewModel: ObservableObject {
    associatedtype T: Identifiable & Equatable
    var itemList: [T] { get }
    var selectedList: [T] { get set }
    var spacing: CGFloat { get }
    var selectionCount: Int? { get }
    var emptyStateMessage: String? { get }
    
    func rowTap(_ item: T) -> Bool
}

public class DefaultPickerListViewModel<T>: PickerListViewModel where T: Identifiable & Equatable {
    @Published public var itemList: [T]
    @Binding public var bindingList: [T]
    @Published public var selectedList: [T]
    @Published public var spacing: CGFloat
    @Published public var selectionCount: Int?
    @Published public var emptyStateMessage: String?

    public init(
        itemList: [T],
        selectedList: Binding<[T]>,
        spacing: CGFloat = 8,
        selectionCount: Int? = nil,
        emptyStateMessage: String? = nil
    ) {
        self.itemList = itemList
        self._bindingList = selectedList
        self.selectedList = selectedList.wrappedValue
        self.spacing = spacing
        self.selectionCount = selectionCount
        self.emptyStateMessage = emptyStateMessage
    }
    
    public func rowTap(_ item: T) -> Bool {
        if let index = selectedList.firstIndex(of: item) {
            _ = withAnimation(.snappy) {
                selectedList.remove(at: index)
            }
        } else {
            if selectedList.count < (selectionCount ?? itemList.count) {
                withAnimation(.snappy) {
                    selectedList.append(item)
                }
            }
            if selectionCount == 1 {
                selectedList = [item]
                bindingList = selectedList
                return true
            }
        }
        bindingList = selectedList
        return false
    }
    
}
