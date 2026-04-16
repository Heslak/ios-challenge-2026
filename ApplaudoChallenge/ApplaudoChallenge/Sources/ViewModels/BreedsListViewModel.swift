//
//  BreedsListViewModel.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI
import Combine
import NetworkLayer

class BreedsListViewModel: ObservableObject {
    let dataService: BreedsListServiceProtocol
    var cancellables = Set<AnyCancellable>()
    var breedsList: [Breed] = []
    
    @Published var state: BreedsListStateView = .didAppear
    
    init(dataService: BreedsListServiceProtocol) {
        self.dataService = dataService
    }
    
    func fetchCats() {
        guard state != .loading else { return }
        
        state = .loading
        
        dataService
            .fetchBreedsList()
            .sink { error in
                switch error {
                case .failure(let error):
                    self.state = .error(error: error.localizedDescription)
                case .finished:
                    if self.breedsList.isEmpty {
                        self.state = .empty
                    } else {
                        self.state = .loaded(breedsList: self.breedsList)
                    }
                }
            } receiveValue: { newList in
                self.breedsList = newList
            }
            .store(in: &cancellables)
    }
}
