//
//  TemperamentSection.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct TemperamentSection: View {
    let title: String
    let temperament: String
    
    var tags: [String] {
        temperament.components(separatedBy: ", ")
    }

    var body: some View {
        BaseSection(
            title: title,
            systemImage: "balloon",
            content: {
                buildContent()
            }
        )
    }
    
    @ViewBuilder
    private func buildContent() -> some View {
        FlowLayout(spacing: AppTheme.Spacing.sm) {
            ForEach(tags, id: \.self) { tag in
                TemperamentTagView(text: tag)
            }
        }
    }
}

#Preview {
    TemperamentSection(
        title: "Temperament",
        temperament: "Active, Energetic, Independent, Intelligent, Gentle"
    )
}
