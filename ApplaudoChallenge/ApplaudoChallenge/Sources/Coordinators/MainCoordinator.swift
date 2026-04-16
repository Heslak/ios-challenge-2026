//
//  MainViewModel.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import NetworkLayer
import LocalDataLayer
import SwiftUI

class MainCoordinator: ObservableObject {
    
    @MainActor @ViewBuilder
    func buildBreedsListView() -> some View {
        if let localStoreService = LocalDataFactory.makeFetchAllCatsService() {
            let dataService = NetworkFactory.makeBreedsListService()
            let viewModel = BreedsListViewModel(
                dataService: dataService,
                localStoreService: localStoreService
            )
            
            BreedsListView(
                viewModel: viewModel
            )
        }
    }
    
    @MainActor @ViewBuilder
    func buildAddCatView() -> some View {
        if let localStoreService = LocalDataFactory.makeSaveCatService() {
            let viewModel = AddCatViewModel(
                localStoreService: localStoreService
            )
            
            AddCatView(viewModel: viewModel)
        }
    }
}
