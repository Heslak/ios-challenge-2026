import SwiftUI

@main
struct ApplaudoChallengeApp: App {
    @StateObject var coordinator = ApplaudoChallengeAppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            coordinator.buildMainView()
        }
    }
}
