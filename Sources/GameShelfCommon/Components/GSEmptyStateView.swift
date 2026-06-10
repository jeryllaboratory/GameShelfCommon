// GSEmptyStateView.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSEmptyStateView: View {
    let systemImage: String
    let title: String
    let message: String

    public init(systemImage: String, title: String, message: String) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
    }

    public var body: some View {
        VStack(spacing: GSSpacing.sm) {
            Image(systemName: systemImage)
                .font(.system(size: 40, weight: .regular))
                .foregroundStyle(GSColor.secondaryText)

            Text(title)
                .font(GSTypography.title2)
                .foregroundStyle(GSColor.primaryText)

            Text(message)
                .font(GSTypography.body)
                .foregroundStyle(GSColor.secondaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal, GSSpacing.lg)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
