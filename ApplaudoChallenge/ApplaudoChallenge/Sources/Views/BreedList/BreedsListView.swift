//
//  BreedsListView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI
import NetworkLayer
import Combine

struct BreedsListView: View {
    @StateObject var viewModel: BreedsListViewModel
    @Environment(\.selectedTab) var selectedTab
    
    var body: some View {
        buildBody()
    }
    
    @ViewBuilder
    func buildBody() -> some View {
        switch viewModel.state {
        case .loading:
            ProgressView()
                .progressViewStyle(.circular)
                .padding()
        case .empty:
            buildEmptyStateView()
        case .error(let error):
            buildErrorStateView(with: error)
        case .loaded(let breedsList):
            buildScrollView(from: breedsList)
        }
    }
    
    @ViewBuilder
    func buildEmptyStateView() -> some View {
        EmptyStateView(
            systemImage: "cat",
            title: "No Cats Yet",
            message: "Start by adding your first cat breed to the collection.",
            buttonTitle: "Add a Cat",
            action: {
                selectedTab.wrappedValue = .addCat
            }
        )
    }
    
    @ViewBuilder
    func buildErrorStateView(with error: String) -> some View {
        EmptyStateView(
            systemImage: "pawprint.fill",
            title: "An error occurred",
            message: error,
            buttonTitle: "Try again",
            action: {
                viewModel.fetchCats()
            }
        )
    }
    
    @ViewBuilder
    func buildScrollView(from breedsList: [Breed]) -> some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.md) {
                ForEach(breedsList, id: \.id) { breed in
                    buildNavigationLink(from: breed)
                }
            }
        }.onAppear {
            viewModel.fetchCats()
        }.refreshable {
            viewModel.fetchCats()
        }
    }
    
    @ViewBuilder
    func buildNavigationLink(from breed: Breed) -> some View {
        NavigationLink {
            CatDetailView()
        } label: {
            AppCard(
                title: breed.name,
                subtitle: String(breed.description.prefix(while: { $0 != "." })),
                imageSystemName: "cat"
            )
            .multilineTextAlignment(.leading)
        }
    }
}

#Preview {
    let viewModel = BreedsListViewModel(
        dataService: MockBreedListService()
    )
    
    BreedsListView(
        viewModel: viewModel
    )
}

struct MockBreedListService: BreedsListServiceProtocol {
    func fetchBreedsList() -> AnyPublisher<[Breed], NetworkError> {
        return Just([Breed.mock])
            .setFailureType(to: NetworkError.self)
            .eraseToAnyPublisher()
    }
}
