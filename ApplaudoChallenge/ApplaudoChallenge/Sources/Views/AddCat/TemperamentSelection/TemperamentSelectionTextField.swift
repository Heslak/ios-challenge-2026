//
//  TemperamentSelectionTextField.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct TemperamentSelectionTextField: View {
    @ObservedObject var viewModel: AddCatViewModel
    
    var body: some View {
        HStack(alignment: .bottom) {
            AppTextField(
                label: "Temperament",
                placeholder: "Add custom trait...",
                text: $viewModel.customTrait,
                icon: "balloon"
            )
            
            Button(action: viewModel.addTrait) {
                Image(systemName: "plus")
                    .resizable()
                    .padding()
                    .frame(width: 54.0, height: 54.0)
                    .foregroundColor(.white)
                    .background(AppTheme.Colors.primary)
                    .clipShape(Circle())
                
            }
        }
    }
}
