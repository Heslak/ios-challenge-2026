//
//  BreedsListView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI
import NetworkLayer
import Combine
import LocalDataLayer

struct BreedsListView: View {
    @StateObject var viewModel: BreedsListViewModel
    @Environment(\.selectedTab) var selectedTab
    @Environment(\.shouldReload) var shouldReload
    
    var body: some View {
        buildBody()
            .animation(.easeInOut, value: viewModel.state)
            .transition(.opacity)
            .onAppear {
                if viewModel.state == .empty || viewModel.state ==  .didAppear {
                    viewModel.fetchCats()
                }
            }.onChange(of: shouldReload.wrappedValue) { (_, newValue) in
                if newValue {
                    viewModel.fetchCats()
                    shouldReload.wrappedValue = false
                }
            }
    }
    
    @ViewBuilder
    func buildBody() -> some View {
        switch viewModel.state {
        case .loading:
            ProgressView()
                .progressViewStyle(.circular)
                .padding()
        case .empty, .didAppear:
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
                ForEach(breedsList.enumerated(), id: \.offset) { index, breed in
                    buildNavigationLink(from: breed, in: index)
                }
            }
        }.refreshable {
            viewModel.fetchCats()
        }
    }
    
    @ViewBuilder
    func buildNavigationLink(from breed: Breed, in index: Int) -> some View {
        NavigationLink {
            BreedDetailView(breed: breed)
        } label: {
            AppCard(
                title: breed.name,
                subtitle: String(breed.description.prefix(while: { $0 != "." })),
                imageSystemName: index%2 == 0 ? "cat" : "cat.fill"
            )
            .multilineTextAlignment(.leading)
        }
    }
}

#Preview {
    let viewModel = BreedsListViewModel(
        dataService: MockBreedListService(),
        localStoreService: MockFetchAllLocalDataStore()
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

struct MockFetchAllLocalDataStore: FetchAllCatsServiceProtocol {
    func fetchAllBreeds() -> AnyPublisher<[Breed], Never> {
        return Just([Breed.mock])
            .eraseToAnyPublisher()
    }
}
