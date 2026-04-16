//
//  TemperamentSelectionView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct TemperamentSelectionView: View {
    @ObservedObject var viewModel: AddCatViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            
            buildTemperamentSelectionTextField()
            
            buildLayoutTraits()
        }
    }
    
    @ViewBuilder
    func buildTemperamentSelectionTextField() -> some View {
        TemperamentSelectionTextField(
            viewModel: viewModel
        )
    }
    
    @ViewBuilder
    func buildLayoutTraits() -> some View {
        FlowLayout(spacing: AppTheme.Spacing.sm) {
            ForEach(viewModel.suggestedTraits, id: \.self) { trait in
                let isSelected = viewModel.selectedTemperaments.contains(trait)
                TemperamentSelectionButton(
                    trait: trait,
                    isSelected: isSelected
                ) {
                    if isSelected {
                        viewModel.selectedTemperaments.remove(trait)
                    } else {
                        viewModel.selectedTemperaments.insert(trait)
                    }
                }
            }
        }
    }
}
