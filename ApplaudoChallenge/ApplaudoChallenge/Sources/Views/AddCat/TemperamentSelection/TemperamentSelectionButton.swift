//
//  TemperamentSelectionButton.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct TemperamentSelectionButton: View {
    let trait: String
    let isSelected: Bool
    let action: () -> Void
    
    var color: Color {
        return isSelected ? AppTheme.Colors.primary : AppTheme.Colors.secondary
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.xs) {
                Image(systemName: "plus").font(.caption2)
                Text(trait)
            }
            .padding(.horizontal, AppTheme.Spacing.md)
            .padding(.vertical, AppTheme.Spacing.sm)
            .background(AppTheme.Colors.background)
            .foregroundColor(color)
            .overlay(Capsule().stroke(color))
        }
        .clipShape(Capsule())
    }
}

#Preview {
    @Previewable @State var isSelected: Bool = false
    TemperamentSelectionButton(
        trait: "Active",
        isSelected: isSelected,
        action: {
            isSelected.toggle()
        }
    )
}
