// GSErrorStateView.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSErrorStateView: View {
    let title: String
    let message: String
    let retryTitle: String
    let retryAction: (() -> Void)?

    public init(
        title: String = "Something went wrong",
        message: String,
        retryTitle: String = "Try Again",
        retryAction: (() -> Void)? = nil
    ) {
        self.title = title
        self.message = message
        self.retryTitle = retryTitle
        self.retryAction = retryAction
    }

    public var body: some View {
        VStack(spacing: GSSpacing.md) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 40, weight: .regular))
                .foregroundStyle(GSColor.warning)

            VStack(spacing: GSSpacing.xs) {
                Text(title)
                    .font(GSTypography.title2)
                    .foregroundStyle(GSColor.primaryText)

                Text(message)
                    .font(GSTypography.body)
                    .foregroundStyle(GSColor.secondaryText)
                    .multilineTextAlignment(.center)
            }

            if let retryAction {
                Button(retryTitle, action: retryAction)
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding(GSSpacing.lg)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
