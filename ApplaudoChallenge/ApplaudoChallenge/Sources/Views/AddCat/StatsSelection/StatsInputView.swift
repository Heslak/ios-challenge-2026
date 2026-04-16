//
//  StatsInputView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct StatsInputView: View {
    @ObservedObject var viewModel: AddCatViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xs) {
            // Label
            Text("Stats")
                .font(AppTheme.Fonts.caption)
                .foregroundColor(AppTheme.Colors.textSecondary)

            VStack(spacing: AppTheme.Spacing.md) {
                StatStepper(
                    label: "Affection Level",
                    value: $viewModel.affectionLevel,
                    color: AppTheme.Colors.primary
                )
                
                StatStepper(
                    label: "Intelligence",
                    value: $viewModel.intelligence,
                    color: AppTheme.Colors.primary
                )
                
                StatStepper(
                    label: "Adaptability",
                    value: $viewModel.adaptability,
                    color: AppTheme.Colors.primary
                )
            }
            .padding()
            .background(Color(.systemGray6).opacity(0.5))
            .cornerRadius(15)
        }
    }
}

#Preview {
    StatsInputView(
        viewModel: AddCatViewModel(
            localStoreService: MockSaveLocalDataStore()
        )
    )
}
