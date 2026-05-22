//
//  File.swift
//
//
//  Created by Yusuf Tekin on 8.05.2024.
//

import SwiftUI

public protocol Naming {
    var title: String { get set }
}

public struct TagLayoutView<Content, T>: View where Content: View, T: Identifiable & Naming {
    private let tags: [T]
    private var tagFont: UIFont
    private let padding: CGFloat
    private let parentWidth: CGFloat
    private var rowCount: Int?
    private let content: (T?) -> Content
    private var elementsCountByRow: [Int] = []

    public init(_ tags: [T],
                tagFont: UIFont,
                padding: CGFloat,
                maxRowCount: Int? = nil,
                parentWidth: CGFloat,
                content: @escaping (T?) -> Content) {
        self.tags = tags
        self.tagFont = tagFont
        self.padding = padding
        self.parentWidth = parentWidth
        self.content = content
        self.rowCount = maxRowCount
        
        elementsCountByRow = getElementsCountByRow(parentWidth)
        
        self.rowCount = maxRowCount.flatMap({ min($0, elementsCountByRow.count) })
    }

    private func getElementsCountByRow(_ rowSize: CGFloat) -> [Int] {
        let tagWidths = tags.map { $0.title.widthOfString(usingFont: self.tagFont) }

        var currentRowTotalWidth: CGFloat = 0.0
        var currentRowElementsCount: Int = 0
        var result: [Int] = []

        for tagWidth in tagWidths {
            let fixedTagWidth = tagWidth + (2 * padding)
            if currentRowTotalWidth + fixedTagWidth <= rowSize {
                currentRowTotalWidth += fixedTagWidth
                currentRowElementsCount += 1
                guard result.count != 0 else { result.append(1); continue }
                result[result.count - 1] = currentRowElementsCount
            } else {
                currentRowTotalWidth = fixedTagWidth
                currentRowElementsCount = 1
                result.append(1)
            }
        }
        return result
    }

    private func getTag(elementsCountByRow: [Int], rowIndex: Int, elementIndex: Int) -> T? {
        let sumOfPreviousRows = elementsCountByRow.enumerated().reduce(0) { total, next in
            if next.offset < rowIndex {
                return total + next.element
            } else {
                return total
            }
        }
        let orderedTagsIndex = sumOfPreviousRows + elementIndex
        guard tags.count > orderedTagsIndex else { return nil }
        return tags[orderedTagsIndex]
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(0 ..< (rowCount ?? self.elementsCountByRow.count), id: \.self) { rowIndex in
                HStack {
                    ForEach(0 ..< self.elementsCountByRow[rowIndex], id: \.self) { elementIndex in
                        self.content(self.getTag(elementsCountByRow: self.elementsCountByRow, rowIndex: rowIndex, elementIndex: elementIndex))
                    }
                    Spacer()
                }.padding(.vertical, 4)
            }
        }
    }
}

extension String {
    func widthOfString(usingFont font: UIFont) -> CGFloat {
        let fontAttributes = [NSAttributedString.Key.font: font]
        let size = self.size(withAttributes: fontAttributes)
        return size.width
    }

    func heightOfString(usingFont font: UIFont) -> CGFloat {
        let fontAttributes = [NSAttributedString.Key.font: font]
        let size = self.size(withAttributes: fontAttributes)
        return size.height
    }
}
