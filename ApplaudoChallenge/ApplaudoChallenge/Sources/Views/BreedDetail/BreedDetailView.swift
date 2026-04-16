//
//  BreedDetailView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI
import NetworkLayer

struct BreedDetailView: View {
    let breed: Breed
    
    var body: some View {
        buildBody()
    }
    
    @ViewBuilder
    private func buildBody() -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                buildHeaderSection()
                
                VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                    buildAboutSection()
                    
                    buildTemperamentSection()
                    
                    buildStatsSection()
                }
                .padding(.horizontal, AppTheme.Spacing.lg)
            }
        }
        .ignoresSafeArea(edges: .top)
    }
    
    @ViewBuilder
    private func buildHeaderSection() -> some View {
        HeaderView(
            url: breed.image?.url ?? "",
            name: breed.name,
            origin: breed.origin,
            lifeSpan: breed.lifeSpan
        )
    }
    
    @ViewBuilder
    private func buildAboutSection() -> some View {
        InfoSection(
            title: "About",
            content: breed.description
        )
    }
    
    @ViewBuilder
    private func buildTemperamentSection() -> some View {
        TemperamentSection(
            title: "Temperament",
            temperament: breed.temperament
        )
    }
    
    @ViewBuilder
    private func buildStatsSection() -> some View {
        StatsSection(
            title: "Stats",
            affectionLevel: breed.affectionLevel,
            intelligence: breed.intelligence,
            adaptability: breed.adaptability
        )
    }
}

// MARK: - Preview

#Preview {
    BreedDetailView(
        breed: Breed.mock
    )
}
