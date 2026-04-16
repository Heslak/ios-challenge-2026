//
//  BreedsListViewModel.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI
import Combine
import NetworkLayer
import LocalDataLayer

class BreedsListViewModel: ObservableObject {
    let dataService: BreedsListServiceProtocol
    let localStoreService: FetchAllCatsServiceProtocol
    var cancellables = Set<AnyCancellable>()
    var breedsList: [Breed] = []
    
    @Published var state: BreedsListStateView = .didAppear
    
    init(
        dataService: BreedsListServiceProtocol,
        localStoreService: FetchAllCatsServiceProtocol
    ) {
        self.dataService = dataService
        self.localStoreService = localStoreService
    }
    
    func fetchCats() {
        guard state != .loading else { return }
        
        withAnimation {
            state = .loading
        }
        
        let localPublisher = localStoreService
            .fetchAllBreeds()
            .setFailureType(to: NetworkError.self)
        
        let remotePublisher = dataService.fetchBreedsList()
        
        Publishers.Zip(localPublisher, remotePublisher)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let error):
                    withAnimation {
                        self.state = .error(error: error.localizedDescription)
                    }
                case .finished:
                    if self.breedsList.isEmpty {
                        withAnimation {
                            self.state = .empty
                        }
                    } else {
                        withAnimation {
                            self.state = .loaded(breedsList: self.breedsList)
                        }
                    }
                }
            }, receiveValue: { result1, result2 in
                self.breedsList = result1 + result2
            })
            .store(in: &cancellables)
    }
}
