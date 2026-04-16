//
//  TemperamentTag.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct TemperamentTagView: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(AppTheme.Fonts.body)
            .padding(.horizontal, AppTheme.Spacing.md)
            .padding(.vertical, AppTheme.Spacing.sm)
            .background(
                .clear
            )
            .foregroundColor(
                AppTheme.Colors.primary
            )
            .clipShape(
                Capsule()
            )
            .overlay(
                Capsule()
                    .stroke(AppTheme.Colors.primary, lineWidth: 2)
            )
    }
}

#Preview {
    TemperamentTagView(
        text: "Active"
    )
}
