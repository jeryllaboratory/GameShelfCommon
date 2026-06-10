// GSChipView.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSChipView: View {
    let title: String
    let systemImage: String?

    public init(title: String, systemImage: String? = nil) {
        self.title = title
        self.systemImage = systemImage
    }

    public var body: some View {
        HStack(spacing: GSSpacing.xxs) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 12, weight: .semibold))
            }

            Text(title)
                .font(GSTypography.captionMedium)
                .lineLimit(1)
        }
        .foregroundStyle(GSColor.primaryText)
        .padding(.horizontal, GSSpacing.md)
        .frame(height: 36)
        .background(GSColor.surface)
        .clipShape(Capsule())
    }
}
