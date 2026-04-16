//
//  AddDetailsImageButton.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct AddDetailsImageButton: View {
    var action: () -> Void
    
    var body: some View {
        Button(
            action: action,
            label: {
                Image(systemName: "photo.artframe")
                    .resizable()
                    .aspectRatio(1.0, contentMode: .fit)
                    .foregroundStyle(AppTheme.Colors.secondary.opacity(0.1))
                    .padding()
            }
        )
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.CornerRadius.small))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.CornerRadius.small)
                .stroke(AppTheme.Colors.border, lineWidth: 1)
        )
    }
}

#Preview {
    AddDetailsImageButton(
        action: {
            
        }
    )
}
