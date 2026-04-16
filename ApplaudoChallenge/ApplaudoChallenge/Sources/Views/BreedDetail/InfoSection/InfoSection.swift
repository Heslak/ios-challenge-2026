//
//  InfoSection.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct InfoSection: View {
    let title: String
    let content: String
    
    var body: some View {
        BaseSection(
            title: title,
            systemImage: "info.circle",
            content: {
                buildContent()
            }
        )
    }
    
    @ViewBuilder
    private func buildContent() -> some View {
        Text(content)
            .font(AppTheme.Fonts.body)
            .foregroundColor(AppTheme.Colors.textSecondary)
            .lineSpacing(4)
    }
}
