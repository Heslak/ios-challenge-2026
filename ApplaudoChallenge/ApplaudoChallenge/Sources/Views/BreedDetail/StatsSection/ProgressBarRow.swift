//
//  ProgressBarRow.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct ProgressBarRow: View {
    let label: String
    let value: Int
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            HStack {
                
                Text(label)
                    .font(AppTheme.Fonts.body)
                    .foregroundColor(AppTheme.Colors.secondary)
                
                Spacer()
                
                Text("\(value)/5")
                    .font(AppTheme.Fonts.caption)
            }
            
            HStack(spacing: AppTheme.Spacing.xs) {
                ForEach(1...5, id: \.self) { index in
                    Capsule()
                        .fill(
                            index <= value ? color : Color.gray.opacity(0.2)
                        )
                        .frame(height: 7)
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: AppTheme.Spacing.md) {
        ProgressBarRow(
            label: "Affection Level",
            value: 4,
            color: AppTheme.Colors.primary
        )
        
        ProgressBarRow(
            label: "Intelligence",
            value: 3,
            color: AppTheme.Colors.secondary
        )
    }
    .padding(AppTheme.Spacing.lg)
    
}
