// GSShadow.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSShadowModifier: ViewModifier {
    public init() {}

    public func body(content: Content) -> some View {
        content.shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
    }
}

public extension View {
    func gsCardShadow() -> some View {
        modifier(GSShadowModifier())
    }
}
