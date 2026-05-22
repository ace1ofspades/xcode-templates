//
//  File.swift
//
//
//  Created by Yusuf Tekin on 25.03.2024.
//

import Foundation
import Localization

public extension Date {
    func string(format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
}

public extension Date.FormatStyle {
    static let monthYear = "MMMM yyyy"
}

public extension Date? {
    static let isoFormat: String = "yyyy-MM-dd'T'HH:mm:ss"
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

    var stringRepresentableSince: String? {
        guard let date = self else { return nil }
        // Şu anki tarih
        let currentDate = Date()

        // Tarih farkı hesaplama
        let timeDifference = Int(currentDate.timeIntervalSince(date))

        // Farkı yıl, ay, hafta, gün, saat ve dakika cinsine ayırma
        let minute = 60
        let hour = 60 * minute
        let day = 24 * hour
        let week = 7 * day
        let month = 30 * day
        let year = 365 * day

        if timeDifference >= year {
            let years = timeDifference / year
            return String(format: Localization.Date.formatYear, years.description)
        }

        if timeDifference >= month {
            let months = timeDifference / month
            return String(format: Localization.Date.formatMonth, months.description)
        }

        if timeDifference >= week {
            let weeks = timeDifference / week
            let result = String(format: Localization.Date.formatWeek, weeks.description)
            return result
        }

        if timeDifference >= day {
            let days = timeDifference / day
            return String(format: Localization.Date.formatDay, days.description)
        }

        if timeDifference >= hour {
            let hours = timeDifference / hour
            return String(format: Localization.Date.formatHour, hours.description)
        }

        if timeDifference >= minute {
            let minutes = timeDifference / minute
            return String(format: Localization.Date.formatMinute, minutes.description)
        }

        let seconds = timeDifference
        return String(format: Localization.Date.formatSecond, seconds.description)
    }

    var stringRepresentableMember: String? {
        guard let date = self else { return nil }
        // Şu anki tarih
        let currentDate = Date()

        // Tarih farkı hesaplama
        let timeDifference = Int(currentDate.timeIntervalSince(date))

        // Farkı yıl, ay, hafta, gün, saat ve dakika cinsine ayırma
        let minute = 60
        let hour = 60 * minute
        let day = 24 * hour
        let month = 30 * day
        let year = 365 * day

        if timeDifference >= year {
            let years = timeDifference / year
            return String(format: Localization.Date.memberForYear, years.description)
        }

        if timeDifference >= month {
            let months = timeDifference / month
            return String(format: Localization.Date.memberForMonth, months.description)
        }

        return Localization.Date.newMember
    }
}

public extension Date {
    static func combine(date: Date?, time: Date?) -> Date? {
        guard let date else { return nil }
        guard let time else { return date }
        let calendar = Calendar.current
        // İlk tarihin bileşenlerini al
        let dateComponents = calendar.dateComponents([.year, .month, .day], from: date)

        // İkinci tarihin saat bileşenlerini al
        let timeComponents = calendar.dateComponents([.hour, .minute, .second], from: time)

        // Yeni bileşenleri birleştir
        var combinedComponents = DateComponents()
        combinedComponents.year = dateComponents.year
        combinedComponents.month = dateComponents.month
        combinedComponents.day = dateComponents.day
        combinedComponents.hour = timeComponents.hour
        combinedComponents.minute = timeComponents.minute
        combinedComponents.second = timeComponents.second

        // Yeni tarih oluştur
        if let combinedDate = calendar.date(from: combinedComponents) {
            return combinedDate
        } else {
            return nil
        }
    }
}

public extension Date {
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
