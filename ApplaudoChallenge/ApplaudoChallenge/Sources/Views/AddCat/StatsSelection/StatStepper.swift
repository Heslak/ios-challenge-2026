//
//  StatStepper.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct StatStepper: View {
    let label: String
    @Binding var value: Int
    let color: Color
    
    var body: some View {
        ProgressBarRow(
            label: label,
            value: value,
            color: color
        ).onTapGesture {
            if value < 5 {
                value += 1
            } else {
                value = 0
            }
        }
    }
}

#Preview {
    StatStepper(
        label: "Energy Level",
        value: .constant(3),
        color: AppTheme.Colors.primary
    )
}
