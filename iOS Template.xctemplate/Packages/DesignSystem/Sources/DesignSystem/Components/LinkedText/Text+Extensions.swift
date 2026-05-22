//
//  Text+Extensions.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 13.03.2025.
//

import SwiftUI

public extension Text {
    init(formattedText: String, linkedTextlist: [LinkedText]) {
        var baseString = formattedText
        var attributedString = AttributedString(baseString)
        var linkedTextIndex = 0

        for linkedText in linkedTextlist {
            guard linkedTextIndex < linkedTextlist.count else { break }

            if baseString.contains("%@") {
                var linkAttributes = AttributeContainer()
                if let link = linkedText.link{
                    linkAttributes.link = URL(string: link)
                }
                linkAttributes.foregroundColor = linkedText.color
                //linkAttributes.underlineStyle = .single

                let linkedTextAttributed = AttributedString(
                    linkedText.text,
                    attributes: linkAttributes
                )

                // %@ ile değiştir
                baseString = baseString.replacingFirstOccurrence(of: "%@", with: linkedText.text)

                // AttributedString'i güncelle
                if let index = attributedString.range(of: "%@") {
                    attributedString.replaceSubrange(
                        index,
                        with: linkedTextAttributed
                    )
                }

                linkedTextIndex += 1
            }
        }

        self.init(attributedString)
    }
}

extension String {
    func replacingFirstOccurrence(of target: String, with replacement: String) -> String {
        guard let range = range(of: target) else { return self }
        return replacingCharacters(in: range, with: replacement)
    }
}
