//
//  File.swift
//  
//
//  Created by Yusuf Tekin on 21.05.2024.
//

import UIKit

public extension NSAttributedString {
    convenience init?(html: String) {
        guard html.isEmpty == false else { return nil }
        guard let data = html.data(using: .utf8) else { return nil }
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue,
        ]
        try? self.init(data: data, options: options, documentAttributes: nil)
    }
}

public extension NSMutableAttributedString {
    var paragraph: NSMutableAttributedString {
        enumerateAttribute(.paragraphStyle, in: NSMakeRange(0, length), options: .longestEffectiveRangeNotRequired) { value, range, _ in
            guard let paragraphStyle = value as? NSParagraphStyle else { return }
            let mutableParagraphStyle = NSMutableParagraphStyle()
            mutableParagraphStyle.setParagraphStyle(paragraphStyle)
            if mutableParagraphStyle.alignment == .natural {
                mutableParagraphStyle.alignment = .left
            }
            addAttribute(.paragraphStyle, value: mutableParagraphStyle, range: range)
        }
        return self
    }

    func with(font: UIFont) -> NSMutableAttributedString {
        enumerateAttribute(NSAttributedString.Key.font, in: NSMakeRange(0, length), options: .longestEffectiveRangeNotRequired, using: { value, range, _ in
            let originalFont = value as! UIFont
            if let newFont = applyTraitsFromFont(originalFont, to: font) {
                self.addAttribute(NSAttributedString.Key.font, value: newFont, range: range)
            }
        })
        return self
    }

    func applyTraitsFromFont(_ f1: UIFont, to f2: UIFont) -> UIFont? {
        let originalTrait = f1.fontDescriptor.symbolicTraits
        let size2 = f1.fontDescriptor.pointSize

        if originalTrait.contains(.traitBold) {
            var traits = f2.fontDescriptor.symbolicTraits
            traits.insert(.traitBold)
            if let fd = f2.fontDescriptor.withSymbolicTraits(traits) {
                return UIFont(descriptor: fd, size: size2)
            }
        }
        if originalTrait.contains(.traitItalic) {
            var traits = f2.fontDescriptor.symbolicTraits
            traits.insert(.traitItalic)
            if let fd = f2.fontDescriptor.withSymbolicTraits(traits) {
                return UIFont(descriptor: fd, size: size2)
            }
        }

        let fd = f2.fontDescriptor
        let size = fd.pointSize
        return UIFont(descriptor: fd, size: size)
    }
}
