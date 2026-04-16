//
//  MainViewModel.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import NetworkLayer
import SwiftUI

class MainCoordinator: ObservableObject {
    
    @ViewBuilder
    func buildCatListView() -> some View {
        let dataService = NetworkFactory.makeCatListService()
        let viewModel = BreedsListViewModel(dataService: dataService)
        
        BreedsListView(
            viewModel: viewModel
        )
    }
}
