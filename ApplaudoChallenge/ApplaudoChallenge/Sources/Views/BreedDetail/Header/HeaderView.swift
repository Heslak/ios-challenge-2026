//
//  HeaderView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct HeaderView: View {
    let url: String
    let name: String
    let origin: String
    let lifeSpan: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            HeaderAsyncImage(url: url)
            
            buildGradientOverlay()
            
            HeaderInfoView(
                name: name,
                origin: origin,
                lifeSpan: lifeSpan
            )
        }
    }
    
    @ViewBuilder
    private func buildGradientOverlay() -> some View {
        LinearGradient(
            gradient: Gradient(
                colors: [
                    .clear,
                    .black.opacity(0.7)
                ]
            ),
            startPoint: .center, endPoint: .bottom
        )
    }
}

struct HeaderInfoView: View {
    let name: String
    let origin: String
    let lifeSpan: String

    var body: some View {
        buildBody()
    }
    
    @ViewBuilder
    private func buildBody() -> some View {
        buildVertizalStack()
    }
    
    @ViewBuilder
    private func buildVertizalStack() -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            
            Text(name)
                .font(AppTheme.Fonts.title)

            buildHorizontalStack()
        }
        .padding(AppTheme.Spacing.md)
        .foregroundColor(.white)
    }
    
    @ViewBuilder
    private func buildHorizontalStack() -> some View {
        HStack {
            buildLabels()
        }
        .cornerRadius(AppTheme.Spacing.md)
    }
    
    @ViewBuilder
    private func buildLabels() -> some View {
        Label(
            origin,
            systemImage: "flag.fill"
        )
        .font(AppTheme.Fonts.headline)
        
        Spacer()
        
        Label(
            "\(lifeSpan) yrs",
            systemImage: "clock"
        )
        .font(AppTheme.Fonts.headline)
        .padding(.horizontal, AppTheme.Spacing.sm)
        .padding(.vertical, AppTheme.Spacing.xs)
        .background(.ultraThinMaterial)
        .cornerRadius(AppTheme.CornerRadius.large)
    }
}
