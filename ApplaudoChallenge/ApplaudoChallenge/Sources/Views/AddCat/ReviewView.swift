//
//  ReviewView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI
import SwiftData
import LocalDataLayer
import NetworkLayer
import Combine

struct ReviewView: View {
    @ObservedObject var viewModel: AddCatViewModel
    @Environment(\.selectedTab)
    private var selectedTab
    
    @Environment(\.shouldReload)
    private var shouldReload
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            BreedDetailView(
                breed: viewModel.getBreed()
            ) {
                buildFinishButton()
                
                buildBackButton()
            }
            .scrollPosition($viewModel.position)
            .containerRelativeFrame(.horizontal)
        }
        .safeAreaPadding(.bottom)
    }

    @ViewBuilder
    func buildFinishButton() -> some View {
        AppButton(
            title: "Save",
            style: .primary
        ) {
            viewModel.saveBreed {
                withAnimation(.smooth) {
                    shouldReload.wrappedValue = true
                    selectedTab.wrappedValue = .breeds
                }
            }
        }
    }
    
    @ViewBuilder
    func buildBackButton() -> some View {
        AppButton(
            title: "Return",
            style: .secondary
        ) {
            viewModel.currentStep = 1
        }
    }
}

#Preview {
    ReviewView(
        viewModel: AddCatViewModel(
            localStoreService: MockSaveLocalDataStore()
        )
    )
}

struct MockSaveLocalDataStore: SaveCatServiceProtocol {
    func save(breed: Breed) -> AnyPublisher<Void, Never> {
        return Empty().eraseToAnyPublisher()
    }
}
