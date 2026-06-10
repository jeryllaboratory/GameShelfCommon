// String+DateFormat.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import Foundation

public extension String {
    func toDisplayDate() -> String? {
        formatDate(outputFormat: "MMM dd yyyy")
    }

    func toMonthDayDisplayDate() -> String? {
        formatDate(outputFormat: "MMM dd")
    }

    private func formatDate(outputFormat: String) -> String? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")

        guard let date = inputFormatter.date(from: self) else {
            return nil
        }

        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = outputFormat
        outputFormatter.locale = Locale(identifier: "en_US_POSIX")
        return outputFormatter.string(from: date).uppercased()
    }
}
