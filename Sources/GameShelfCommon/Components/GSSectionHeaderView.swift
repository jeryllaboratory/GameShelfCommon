// GSSectionHeaderView.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSSectionHeaderView: View {
    let title: String
    let subtitle: String?

    public init(title: String, subtitle: String? = nil) {
        self.title = title
        self.subtitle = subtitle
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: GSSpacing.xxs) {
            Text(title.uppercased())
                .font(GSTypography.captionMedium)
                .foregroundStyle(GSColor.secondaryText)
                .tracking(1.2)

            if let subtitle {
                Text(subtitle)
                    .font(GSTypography.body)
                    .foregroundStyle(GSColor.secondaryText)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
