//
//  StatsSection.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct StatsSection: View {
    let title: String
    let affectionLevel: Int
    let intelligence: Int
    let adaptability: Int
    
    var body: some View {
        BaseSection(
            title: title,
            systemImage: "text.page.badge.magnifyingglass",
            content: {
                buildContent()
            }
        )
    }
    
    @ViewBuilder
    private func buildContent() -> some View {
        VStack(spacing: AppTheme.Spacing.md) {
            ProgressBarRow(
                label: "Affection Level",
                value: affectionLevel,
                color: AppTheme.Colors.primary
            )
            
            ProgressBarRow(
                label: "Intelligence",
                value: intelligence,
                color: AppTheme.Colors.success
            )
            
            ProgressBarRow(
                label: "Adaptability",
                value:  adaptability,
                color: AppTheme.Colors.textSecondary
            )
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.surface.opacity(0.5))
        .cornerRadius(AppTheme.CornerRadius.large)
    }
}

#Preview {
    StatsSection(
        title: "Stats",
        affectionLevel: 5,
        intelligence: 5,
        adaptability: 5
    ).padding()
}
