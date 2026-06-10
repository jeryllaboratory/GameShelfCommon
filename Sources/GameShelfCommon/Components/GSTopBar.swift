// GSTopBar.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSTopBar: View {
    let title: String
    let leadingSystemImage: String?
    let trailingSystemImage: String?
    let leadingAction: (() -> Void)?
    let trailingAction: (() -> Void)?

    public init(
        title: String,
        leadingSystemImage: String? = nil,
        trailingSystemImage: String? = nil,
        leadingAction: (() -> Void)? = nil,
        trailingAction: (() -> Void)? = nil
    ) {
        self.title = title
        self.leadingSystemImage = leadingSystemImage
        self.trailingSystemImage = trailingSystemImage
        self.leadingAction = leadingAction
        self.trailingAction = trailingAction
    }

    public var body: some View {
        ZStack {
            Text(title)
                .font(GSTypography.navigationTitle)
                .foregroundStyle(GSColor.primaryText)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .center)

            HStack {
                iconButton(systemImage: leadingSystemImage, action: leadingAction)
                Spacer(minLength: 0)
                iconButton(systemImage: trailingSystemImage, action: trailingAction)
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, GSSpacing.screenHorizontal)
        .padding(.top, GSSpacing.sm)
        .padding(.bottom, GSSpacing.lg)
        .background(GSColor.appBackground)
        .clipped()
    }

    @ViewBuilder
    private func iconButton(
        systemImage: String?,
        action: (() -> Void)?
    ) -> some View {
        if let systemImage {
            Button(
                action: { action?() },
                label: {
                    Image(systemName: systemImage)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(GSColor.primaryText)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
            )
            .buttonStyle(.plain)
        } else {
            Color.clear
                .frame(width: 44, height: 44)
        }
    }
}
