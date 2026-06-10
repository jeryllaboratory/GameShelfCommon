// GSSearchBar.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSSearchBar: View {
    let placeholder: String
    @Binding var text: String

    public init(placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        _text = text
    }

    public var body: some View {
        HStack(spacing: GSSpacing.md) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 26, weight: .regular))
                .foregroundStyle(GSColor.secondaryText)

            searchTextField

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(GSColor.tertiaryText)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, GSSpacing.xl)
        .frame(height: 58)
        .background(GSColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: GSRadius.lg))
    }

    @ViewBuilder
    private var searchTextField: some View {
        #if os(iOS)
        TextField(placeholder, text: $text)
            .font(GSTypography.body)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
        #else
        TextField(placeholder, text: $text)
            .font(GSTypography.body)
        #endif
    }
}
