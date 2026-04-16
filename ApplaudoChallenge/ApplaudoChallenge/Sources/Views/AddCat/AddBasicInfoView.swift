//
//  AddBasicInfoView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

enum AddBasicInfoFocusState: Equatable, Hashable {
    case breedName
    case origin
    case lifeSpan
    case description
    
    static var allCases: [AddBasicInfoFocusState] {
        return [.breedName, .origin, .lifeSpan, .description]
    }
    
    var texfFieldModel: TextFieldInfoModel {
        switch self {
        case .breedName:
            return TextFieldInfoModel(
                label: "Breed Name",
                placeholder: "Enter breed name",
                icon: "cat",
                focusedValue: self,
                error: AddCatViewModelErrors.breedNameEmpty
            )
        case .origin:
            return TextFieldInfoModel(
                label: "Origin",
                placeholder: "Enter origin",
                icon: "flag",
                focusedValue: self,
                error: AddCatViewModelErrors.originEmpty
            )
        case .lifeSpan:
            return  TextFieldInfoModel(
                label: "Life Span (Years)",
                placeholder: "e.g. 14 - 15",
                icon: "clock",
                focusedValue: self,
                error: AddCatViewModelErrors.lifeSpanEmpty
            )
        case .description:
            return TextFieldInfoModel(
                label: "Description",
                placeholder: "Enter a brief description",
                icon: "info.circle",
                focusedValue: self,
                error: AddCatViewModelErrors.descriptionEmpty
            )
        }
        
    }
}

struct AddBasicInfoView: View {
    @ObservedObject var viewModel: AddCatViewModel
    @FocusState.Binding var focusState: AddBasicInfoFocusState?
    var focusStates: [AddBasicInfoFocusState] = [.breedName, .origin, .lifeSpan]
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.lg) {
                ForEach(focusStates, id: \.self) { state in
                    buildTextField(from: state.texfFieldModel)
                }

                buildTemperamenSelectionView()
                
                buildStatsInputView()
                
                buildContinueButton()
                    .safeAreaPadding(.bottom)
            }
        }.scrollPosition($viewModel.position)
    }
    
    @ViewBuilder
    func buildTextField(from model: TextFieldInfoModel) -> some View {
        AppTextField(
            label: model.label,
            placeholder: model.placeholder,
            text: viewModel.textInputBinding(for: model.focusedValue),
            errorMessage: viewModel.errors[model.focusedValue],
            icon: model.icon
        )
        .focusable()
        .focused($focusState, equals: model.focusedValue)
        .onChange(of: focusState) { _, newValue in
            if model.focusedValue == focusState, let focusState {
                viewModel.validateTextField(from: focusState)
            }
        }
    }
        
    @ViewBuilder
    func buildTemperamenSelectionView() -> some View {
        TemperamentSelectionView(viewModel: viewModel)
    }
    
    @ViewBuilder
    func buildStatsInputView() -> some View {
        StatsInputView(viewModel: viewModel)
    }
    
    @ViewBuilder
    func buildContinueButton() -> some View {
        AppButton(
            title: "Continue",
            style: .secondary,
            isEnabled: viewModel.validateBasicInfo()
        ) {
            viewModel.currentStep = 1
        }
    }
}

#Preview {
    AddBasicInfoView(
        viewModel: AddCatViewModel(
            localStoreService: MockSaveLocalDataStore()
        ),
        focusState: FocusState<AddBasicInfoFocusState?>().projectedValue
    )
}
