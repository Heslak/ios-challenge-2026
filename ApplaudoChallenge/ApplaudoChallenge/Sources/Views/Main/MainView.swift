//
//  BaseSection.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

public struct MainView: View {
    @StateObject var coordinator = MainCoordinator()
    @State var selectedTab: AppTab = .breeds
    @State var shouldReload: Bool = false
    
    public var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                coordinator
                    .buildBreedsListView()
                    .navigationTitle("Cats")
            }
            .tabItem {
                Label("Cats", systemImage: "cat")
            }
            .tag(AppTab.breeds)

            // MARK: - Tab 2: Add Cat
            // TODO: Replace placeholder with your AddCatStepperView
            NavigationStack {
                coordinator.buildAddCatView()
                    .navigationTitle("Add Cat")
            }
            .tabItem {
                Label("Add Cat", systemImage: "plus.circle")
            }.tag(AppTab.addCat)
        }
        .environment(\.selectedTab, $selectedTab)
        .environment(\.shouldReload, $shouldReload)
        .tint(AppTheme.Colors.primary)
    }
}

#Preview {
    MainView()
}
