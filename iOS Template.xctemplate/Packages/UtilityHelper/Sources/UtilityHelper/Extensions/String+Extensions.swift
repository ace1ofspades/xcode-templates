//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-07-19.
//

import SwiftUI

public extension String {
    func linked(url: URL?, color: Color = Color.blue) -> Text {
        var attributedString = AttributedString(self)
        guard let range = attributedString.range(of: self) else { return Text(self) }
        attributedString[range].link = url
        attributedString[range].foregroundColor = UIColor(color)
        return Text(attributedString).underline()
    }

    func colored(color: Color = Color.red) -> Text {
        var attributedString = AttributedString(self)
        guard let range = attributedString.range(of: self) else { return Text(self) }
        attributedString[range].foregroundColor = UIColor(color)
        return Text(attributedString).underline()
    }
}

public extension String {
    var isGuid: Bool {
        let guidRegex = "^[{]?[0-9a-fA-F]{8}[-]?[0-9a-fA-F]{4}[-]?[0-9a-fA-F]{4}[-]?[0-9a-fA-F]{4}[-]?[0-9a-fA-F]{12}[}]?$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", guidRegex)
        return predicate.evaluate(with: self)
    }

    var isGuidEmpty: Bool {
        let guidRegex = "^[{]?[0-9a-fA-F]{8}[-]?[0-9a-fA-F]{4}[-]?[0-9a-fA-F]{4}[-]?[0-9a-fA-F]{4}[-]?[0-9a-fA-F]{12}[}]?$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", guidRegex)

        if predicate.evaluate(with: self) {
            let zeroGuidRegex = "^0{8}[-]?0{4}[-]?0{4}[-]?0{4}[-]?0{12}$"
            let zeroPredicate = NSPredicate(format: "SELF MATCHES %@", zeroGuidRegex)
            return zeroPredicate.evaluate(with: self)
        }

        return false
    }
}

public extension String {
    var url: URL? {
        return URL(string: self)
    }
}

public extension String {
    func format(_ format: String) -> String {
        String(format: format, self)
    }

    var doubleFormatter: DoubleFormatter {
        DoubleFormatter(self)
    }

    var priceFormatter: PriceFormatter {
        PriceFormatter(self)
    }
}

public extension Optional where Wrapped == String {
    var orEmpty: String {
        guard let self else { return "" }
        return self
    }

    var orDash: String {
        guard let self else { return "-" }
        return self
    }

    var orDashSpace: String {
        guard let self else { return " - " }
        return self
    }
}

public extension String {
    static var empty: String {
        ""
    }

    static var dash: String {
        "-"
    }

    static var dashSpace: String {
        " - "
    }

    static var centerDot: String {
        "·"
    }

    var notEmptyOrNil: String? {
        isEmpty ? nil : self
    }
}

public extension String {
    var htmlDecoded: String {
        let decodedString = try? NSAttributedString(
            data: Data(utf8),
            options: [.documentType: NSAttributedString.DocumentType.html,
                      .characterEncoding: String.Encoding.utf8.rawValue],
            documentAttributes: nil
        ).string
        return decodedString ?? self
    }

    var strip: NSAttributedString? {
        let htmlStringWithLineBreaks = replacingOccurrences(of: "\n", with: "<br>")

        guard let data = htmlStringWithLineBreaks.data(using: .utf8) else { return nil }
        if let attributedString = try? NSAttributedString(
            data: data,
            options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding: String.Encoding.utf8.rawValue],
            documentAttributes: nil
        ) {
            return attributedString
        }
        return nil
    }

    func detectURLs(host: String? = nil, scheme: String? = nil) -> AttributedString {
        var attributedString = AttributedString(self)
        let types: NSTextCheckingResult.CheckingType = .link
        let detector = try? NSDataDetector(types: types.rawValue)
        let matches = detector?.matches(in: self, options: [], range: NSRange(location: 0, length: utf16.count))

        for match in matches ?? [] {
            if let range = Range(match.range, in: self), let url = match.url {
                let nsRange = NSRange(range, in: self)
                if let attributedRange = Range(nsRange, in: attributedString) {
                    var replacedUrl = url
                    if #available(iOS 16.0, *), let host, let scheme, url.host() == host {
                        let path = replacedUrl.path()
                        if let url = URL(string: String(format: "%@%@%@", scheme, host, path)) {
                            replacedUrl = url
                        }
                    } else if let host, let scheme, url.host == host {
                        let path = replacedUrl.path
                        if let url = URL(string: String(format: "%@%@%@", scheme, host, path)) {
                            replacedUrl = url
                        }
                    }
                    attributedString[attributedRange].link = replacedUrl
                }
            }
        }
        return attributedString
    }

    func detectTags(url: URL?, searchText: String? = nil) -> AttributedString {
        var attributedString = AttributedString(self)

        if let searchText = searchText, !searchText.isEmpty {
            let searchPattern = NSRegularExpression.escapedPattern(for: searchText)
            let searchRegex = try? NSRegularExpression(pattern: searchPattern, options: .caseInsensitive)
            let searchMatches = searchRegex?.matches(in: self, options: [], range: NSRange(location: 0, length: utf16.count))

            for match in searchMatches ?? [] {
                if let range = Range(match.range, in: self) {
                    let nsRange = NSRange(range, in: self)
                    if let attributedRange = Range(nsRange, in: attributedString) {
                        attributedString[attributedRange].foregroundColor = UIColor.link
                    }
                }
            }
        }

        let pattern = "#(\\w+)"
        let regex = try? NSRegularExpression(pattern: pattern, options: [])
        let matches = regex?.matches(in: self, options: [], range: NSRange(location: 0, length: utf16.count))
        for match in matches ?? [] {
            if let range = Range(match.range, in: self) {
                let tag = self[range]
                let nsRange = NSRange(range, in: self)

                if let attributedRange = Range(nsRange, in: attributedString) {
                    let tagString = String(tag).addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
                    if let url = url?.appending(["q": tagString]) {
                        attributedString[attributedRange].link = url
                    }
                    attributedString[attributedRange].foregroundColor = UIColor.link // Optional: Change color to indicate link
                }
            }
        }

        return attributedString
    }
}

extension URL {
    func appending(_ query: [String: String]) -> URL? {
        guard var components = URLComponents(url: self, resolvingAgainstBaseURL: true) else {
            return nil
        }
        var queryItems = components.queryItems ?? []
        queryItems.append(contentsOf: query.map({ URLQueryItem(name: $0.key, value: $0.value) }))
        components.queryItems = queryItems
        return components.url
    }
}

public extension String {
    func cleanEmojis() -> String {
        let allowedCharacters = unicodeScalars
            .filter {
                if $0.properties.isEmojiPresentation {
                    return false
                }
                if $0.properties.isEmoji && $0.properties.numericType != .decimal {
                    return false
                }
                return true
            }
        return String(String.UnicodeScalarView(allowedCharacters))
    }
}

public extension PersonNameComponentsFormatter {
    static func fullname(firstName: String?, lastName: String?) -> String? {
        if firstName == nil || lastName == nil {
            return nil
        }
        return PersonNameComponentsFormatter().string(from: PersonNameComponents(givenName: firstName, familyName: lastName))
    }
}

extension String {
    var hasHTMLContent: Bool {
        let htmlRegex = "<(\"[^\"]*\"|'[^']*'|[^'\">])*>" // Basic HTML tag pattern
        let regex = try? NSRegularExpression(pattern: htmlRegex, options: [])
        let range = NSRange(location: 0, length: utf16.count)
        return regex?.firstMatch(in: self, options: [], range: range) != nil
    }

    @MainActor
    func cleaningHTML(imgPadding: CGFloat = 72) -> String {
        guard hasHTMLContent else { return surroundWithP() }
        var cleanedString = self

        // Ekran genişliğini al
        let screenWidth = UIScreen.main.bounds.width - imgPadding

        // Temizleme işlemlerini sırayla çalıştır
        cleanedString = removeWidthAttributes(from: cleanedString)
        cleanedString = removeHeightAttributes(from: cleanedString)
        cleanedString = removeStyleAttributes(from: cleanedString)
        cleanedString = addResponsiveStyle(to: cleanedString, screenWidth: screenWidth)

        cleanedString = clearEmptyTags(from: cleanedString)
        cleanedString = removeEmptyTags(from: cleanedString)
        cleanedString = consolidateLineBreaks(in: cleanedString)

        return cleanedString
    }

    private func surroundWithP() -> String {
        "<p>\(self)</p>"
    }

    // 1. width özelliğini kaldırma
    private func removeWidthAttributes(from html: String) -> String {
        let pattern = "<img([^>]*?)width=\"[^\"]*\"([^>]*)>"
        return replacePattern(pattern, in: html, withTemplate: "<img$1$2>")
    }

    // 2. height özelliğini kaldırma
    private func removeHeightAttributes(from html: String) -> String {
        let pattern = "<img([^>]*?)height=\"[^\"]*\"([^>]*)>"
        return replacePattern(pattern, in: html, withTemplate: "<img$1$2>")
    }

    // 3. style özelliğini kaldırma
    private func removeStyleAttributes(from html: String) -> String {
        let pattern = "<img([^>]*?)style=\"[^\"]*\"([^>]*)>"
        return replacePattern(pattern, in: html, withTemplate: "<img$1$2>")
    }

    // 4. Responsive stil ekleme (width: 100vw; height: auto)
    private func addResponsiveStyle(to html: String, screenWidth: CGFloat) -> String {
        let pattern = "<img([^>]*)>"
        return replacePattern(pattern, in: html, withTemplate: "<img$1 style=\"max-width: \(screenWidth)px; height: auto;\">")
    }

    // Sadece boşluk, yeni satır ve görünmez karakter içeren boş etiketleri kaldırıyoruz
    private func clearEmptyTags(from html: String) -> String {
        let pattern = ">[\\s\u{200B}]*<"
        return replacePattern(pattern, in: html, withTemplate: "><")
    }

    // 5. Boş etiketleri kaldırma (yalnızca boşluk, yeni satır veya görünmez karakter içeren etiketler)
    private func removeEmptyTags(from html: String) -> String {
        let pattern = "<([a-z][a-z0-9]*)\\b[^>]*>\\s*[\u{200B}\\s]*(<br[^>]*>\\s*)*</\\1>"
        return replacePattern(pattern, in: html, withTemplate: "<br>")
    }

    // 6. Art arda gelen <br> etiketlerini tek bir <br> olarak birleştirme
    private func consolidateLineBreaks(in html: String) -> String {
        let pattern = "(<br[^>]*>\\s*){2,}"
        return replacePattern(pattern, in: html, withTemplate: "<br>")
    }

    // Düzenli ifade ile desen değiştirme işlemi
    private func replacePattern(_ pattern: String, in html: String, withTemplate template: String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { return html }
        let range = NSRange(html.startIndex ..< html.endIndex, in: html)
        return regex.stringByReplacingMatches(in: html, options: [], range: range, withTemplate: template)
    }
}

extension String {
    public func cleanMask() -> String {
        let cleanPhoneNumber = components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        return cleanPhoneNumber
    }

    public func mask(mask: String?, isNumber: Bool = false, reverse: Bool = false) -> String {
        guard let mask = mask else { return self }
        var cleanPhoneNumber = components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        if reverse && cleanPhoneNumber.count <= mask.filter({ $0 == "#" }).count {
            return reverseMask(mask: mask, isNumber: isNumber)
        }
        if isNumber, cleanPhoneNumber.first == "0" {
            cleanPhoneNumber = "0"
        }
        var result = ""
        var index = cleanPhoneNumber.startIndex
        for ch in mask where index < cleanPhoneNumber.endIndex {
            if ch == "#" {
                result.append(cleanPhoneNumber[index])
                index = cleanPhoneNumber.index(after: index)
            } else if ch.isNumber && ch == cleanPhoneNumber[index] {
                result.append(cleanPhoneNumber[index])
                index = cleanPhoneNumber.index(after: index)
            } else {
                result.append(ch)
            }
        }
        return result
    }

    public var cleanNumber: String { components(separatedBy: CharacterSet.decimalDigits.inverted).joined() }
    func reverseMask(mask: String, isNumber: Bool = false) -> String {
        var cleanedText = components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        if isNumber, cleanedText.first == "0" {
            cleanedText = "0"
        }
        let cleanPhoneNumber = cleanedText.reversed()
        let mask = mask.reversed()
        var result = ""
        var index = cleanPhoneNumber.startIndex
        for ch in mask where index < cleanPhoneNumber.endIndex {
            if ch == "#" {
                result.append(cleanPhoneNumber[index])
                index = cleanPhoneNumber.index(after: index)
            } else if ch.isNumber && ch == cleanPhoneNumber[index] {
                result.append(cleanPhoneNumber[index])
                index = cleanPhoneNumber.index(after: index)
            } else {
                result.append(ch)
            }
        }

        return String(result.reversed())
    }
}
