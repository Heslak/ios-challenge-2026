//
//  ApplaudoChallengeAppCoordinator.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI
import LocalDataLayer

class ApplaudoChallengeAppCoordinator: ObservableObject {
    @ViewBuilder
    func buildMainView() -> some View {
        let viewModel = MainCoordinator()
        MainView(coordinator: viewModel)
    }
}
