// GSCardStyle.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSCardStyleModifier: ViewModifier {
    let cornerRadius: CGFloat
    let padding: CGFloat

    public init(
        cornerRadius: CGFloat = GSRadius.lg,
        padding: CGFloat = GSSpacing.md
    ) {
        self.cornerRadius = cornerRadius
        self.padding = padding
    }

    public func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(GSColor.surfaceElevated)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}

public struct GSFlatRowModifier: ViewModifier {
    public init() {}

    public func body(content: Content) -> some View {
        content
            .padding(.vertical, GSSpacing.lg)
            .background(GSColor.appBackground)
    }
}

public extension View {
    func gsCard(
        cornerRadius: CGFloat = GSRadius.lg,
        padding: CGFloat = GSSpacing.md
    ) -> some View {
        modifier(
            GSCardStyleModifier(
                cornerRadius: cornerRadius,
                padding: padding
            )
        )
    }

    func gsFlatRow() -> some View {
        modifier(GSFlatRowModifier())
    }
}
