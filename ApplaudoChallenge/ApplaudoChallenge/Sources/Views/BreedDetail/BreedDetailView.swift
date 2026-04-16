//
//  BreedDetailView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI
import NetworkLayer

struct BreedDetailView<Content: View>: View {
    let breed: Breed
    let content: Content
    
    init(breed: Breed, @ViewBuilder content: () -> Content) {
        self.breed = breed
        self.content = content()
    }
    
    var body: some View {
        buildBody()
    }
    
    @ViewBuilder
    private func buildBody() -> some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                buildHeaderSection()
                
                VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                    buildAboutSection()
                    
                    buildTemperamentSection()
                    
                    buildStatsSection()
                }
                .padding(.horizontal, AppTheme.Spacing.lg)
            }
            
            content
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

extension BreedDetailView where Content == EmptyView {
    init (breed: Breed) {
        self.breed = breed
        self.content = EmptyView()
    }
}

// MARK: - Preview

#Preview {
    BreedDetailView(
        breed: Breed.mock
    )
}
