// GSSnackbarView.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSSnackbarView: View {
    let message: String
    let systemImage: String?

    public init(message: String, systemImage: String? = "checkmark.circle.fill") {
        self.message = message
        self.systemImage = systemImage
    }

    public var body: some View {
        HStack(spacing: GSSpacing.sm) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.white)
            }

            Text(message)
                .font(GSTypography.captionMedium)
                .foregroundStyle(Color.white)
                .lineLimit(2)
                .multilineTextAlignment(.leading)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, GSSpacing.md)
        .padding(.vertical, GSSpacing.sm)
        .background(GSColor.primaryText)
        .clipShape(RoundedRectangle(cornerRadius: GSRadius.md))
        .shadow(color: .black.opacity(0.16), radius: 14, x: 0, y: 8)
        .padding(.horizontal, GSSpacing.screenHorizontal)
    }
}

public struct GSSnackbarModifier: ViewModifier {
    let message: String?
    let duration: UInt64
    let onDismiss: () -> Void

    @State private var dismissTask: Task<Void, Never>?

    public init(
        message: String?,
        duration: UInt64 = 2_000_000_000,
        onDismiss: @escaping () -> Void
    ) {
        self.message = message
        self.duration = duration
        self.onDismiss = onDismiss
    }

    public func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                if let message {
                    GSSnackbarView(message: message)
                        .padding(.bottom, GSSpacing.lg)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.easeInOut(duration: 0.22), value: message)
            .onChange(of: message) { _, newMessage in
                dismissTask?.cancel()

                guard newMessage != nil else { return }

                dismissTask = Task {
                    try? await Task.sleep(nanoseconds: duration)
                    guard !Task.isCancelled else { return }
                    await MainActor.run {
                        onDismiss()
                    }
                }
            }
            .onDisappear {
                dismissTask?.cancel()
            }
    }
}

public extension View {
    func gsSnackbar(
        message: String?,
        duration: UInt64 = 2_000_000_000,
        onDismiss: @escaping () -> Void
    ) -> some View {
        modifier(
            GSSnackbarModifier(
                message: message,
                duration: duration,
                onDismiss: onDismiss
            )
        )
    }
}
