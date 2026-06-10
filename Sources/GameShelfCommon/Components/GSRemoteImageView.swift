// GSRemoteImageView.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

import SwiftUI

public struct GSRemoteImageView: View {
    let url: URL?
    let contentMode: ContentMode

    public init(url: URL?, contentMode: ContentMode = .fill) {
        self.url = url
        self.contentMode = contentMode
    }

    public var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .empty:
                ZStack {
                    GSColor.surface
                    ProgressView()
                }
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            case .failure:
                placeholderView
            @unknown default:
                placeholderView
            }
        }
    }

    private var placeholderView: some View {
        ZStack {
            GSColor.surface
            Image(systemName: "photo")
                .font(.system(size: 28))
                .foregroundStyle(GSColor.secondaryText)
        }
    }
}
