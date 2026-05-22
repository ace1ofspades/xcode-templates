//
//  Date+Extensions.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

extension Date {
    /// Default returns Date()
    init(from: String?, format: String = "dd/MM/yyyy") {
        guard let from = from else {
            self = Date()
            return
        }

        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        isoFormatter.timeZone = TimeZone.current
        if let date = isoFormatter.date(from: from) {
            self = date
            return
        }
        isoFormatter.formatOptions = [.withInternetDateTime]

        if let date = isoFormatter.date(from: from) {
            self = date
            return
        }

        let formatter = DateFormatter()
        formatter.dateFormat = format
        if let date = formatter.date(from: from) {
            self = date
        } else {
            self = Date()
        }
    }
}

extension Date? {
    init(from: String?, format: String = "dd/MM/yyyy") {
        guard let from = from else {
            self = nil
            return
        }

        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        isoFormatter.timeZone = TimeZone.current
        if let date = isoFormatter.date(from: from) {
            self = date
            return
        }
        isoFormatter.formatOptions = [.withInternetDateTime]

        if let date = isoFormatter.date(from: from) {
            self = date
            return
        }

        let formatter = DateFormatter()
        formatter.dateFormat = format
        if let date = formatter.date(from: from) {
            self = date
        } else {
            self = nil
        }
    }
}
