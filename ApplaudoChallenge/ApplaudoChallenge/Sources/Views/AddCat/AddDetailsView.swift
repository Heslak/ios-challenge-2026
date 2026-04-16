//
//  AddDetailsView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct AddDetailsView: View {
    @ObservedObject var viewModel: AddCatViewModel
    @FocusState.Binding var focusState: AddBasicInfoFocusState?
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: AppTheme.Spacing.md) {
                buildDescriptionTextField()
                
                buildImageButton()
                
                Spacer()
                
                buildContinueButton()
                
                buildBackButton()
            }
            .safeAreaPadding(.bottom)
            .padding(.horizontal, AppTheme.Spacing.md)
        }.scrollPosition($viewModel.position)
    }
    
    
    @ViewBuilder
    func buildDescriptionTextField() -> some View {
        let model = AddBasicInfoFocusState.description.texfFieldModel
    
        AppTextField(
            label: model.label,
            placeholder: model.placeholder,
            text: viewModel.textInputBinding(for: .description),
            errorMessage: viewModel.errors[model.focusedValue],
            icon: model.icon
        )
        .focusable()
        .focused($focusState, equals: .description)
        .onChange(of: focusState) { _, newValue in
            if .description == focusState, let focusState {
                viewModel.validateTextField(from: focusState)
            }
        }
    }
    
    @ViewBuilder
    func buildImageButton() -> some View {
        AddDetailsImageButton() {
            //self.viewModel.showImagePicker = true
        }
    }
    
    @ViewBuilder
    func buildContinueButton() -> some View {
        AppButton(
            title: "Continue",
            style: .primary,
            isEnabled: viewModel.validateDetailInfo()
        ) {
            viewModel.currentStep = 2
        }
    }
    
    @ViewBuilder
    func buildBackButton() -> some View {
        AppButton(
            title: "Return",
            style: .secondary
        ) {
            viewModel.currentStep = 0
        }
    }
}

#Preview {
    AddDetailsView(
        viewModel: AddCatViewModel(
            localStoreService: MockSaveLocalDataStore()
        ),
        focusState: FocusState<AddBasicInfoFocusState?>().projectedValue
    )
}
