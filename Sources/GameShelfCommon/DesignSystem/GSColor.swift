// GSColor.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public enum GSColor {
    public static let appBackground = Color.white
    public static let surface = Color(hex: 0xF6F6F7)
    public static let surfaceElevated = Color.white
    public static let primaryText = Color(hex: 0x111111)
    public static let secondaryText = Color(hex: 0x7A7A7A)
    public static let tertiaryText = Color(hex: 0xA7A7A7)
    public static let accent = Color(hex: 0x111111)
    public static let warning = Color(hex: 0xF6C343)
    public static let border = Color(hex: 0xE8E8E8)
    public static let divider = Color(hex: 0xEEEEEE)
    public static let iconBackground = Color(hex: 0xF3F3F4)
}

public extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
