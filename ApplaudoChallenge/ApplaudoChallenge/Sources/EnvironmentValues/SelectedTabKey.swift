//
//  SelectedTabKey.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

extension EnvironmentValues {
    var selectedTab: Binding<AppTab> {
        get { self[SelectedTabKey.self] }
        set { self[SelectedTabKey.self] = newValue }
    }
    
    var shouldReload: Binding<Bool> {
        get { self[ShouldReloadKey.self] }
        set { self[ShouldReloadKey.self] = newValue }
    }
}

private struct SelectedTabKey: EnvironmentKey {
    static let defaultValue: Binding<AppTab> = .constant(.breeds)
}

private struct ShouldReloadKey: EnvironmentKey {
    static let defaultValue: Binding<Bool> = .constant(false)
}
