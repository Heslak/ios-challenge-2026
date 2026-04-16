//
//  AddCatView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

struct AddCatView: View {
    @StateObject var viewModel: AddCatViewModel
    @FocusState var focusState: AddBasicInfoFocusState?

    var body: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            buildHeader()
        
            buildScrollView()
        }
        .padding(.horizontal, AppTheme.Spacing.md)
    }
    
    @ViewBuilder
    func buildHeader() -> some View {
        let title = viewModel.stepTitles[safe: viewModel.currentStep]
        SectionHeader(
            title: title ?? "",
            subtitle: "Tell us about the breed",
            systemImage: "info.circle"
        )
        
        StepperIndicator(
            currentStep: viewModel.currentStep,
            totalSteps: 3,
            stepTitles: ["Basic Info", "Details", "Review"]
        )
        .transition(.opacity)
        .animation(.easeInOut, value: viewModel.currentStep)
    }
    
    
    @ViewBuilder
    func buildScrollView() -> some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 0) {
                AddBasicInfoView(
                    viewModel: viewModel,
                    focusState: $focusState
                )
                .containerRelativeFrame(.horizontal)
                .id(0)
                
                AddDetailsView(
                    viewModel: viewModel,
                    focusState: $focusState
                )
                .containerRelativeFrame(.horizontal)
                .id(1)
                
                ReviewView(
                    viewModel: viewModel
                )
                .containerRelativeFrame(.horizontal)
                .id(2)
            }
            .scrollTargetLayout()
        }
        .scrollDisabled(true)
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: Binding($viewModel.currentStep))
        .transition(.opacity)
        .animation(.easeInOut, value: viewModel.currentStep)
    }
}

#Preview {
    AddCatView(
        viewModel: AddCatViewModel(
            localStoreService: MockSaveLocalDataStore()
        )
    )
}

extension Collection {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}
