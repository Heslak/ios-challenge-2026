import SwiftUI

enum AppTab {
    case breeds, addCat
}

private struct SelectedTabKey: EnvironmentKey {
    static let defaultValue: Binding<AppTab> = .constant(.breeds)
}

extension EnvironmentValues {
    var selectedTab: Binding<AppTab> {
        get { self[SelectedTabKey.self] }
        set { self[SelectedTabKey.self] = newValue }
    }
}

public struct MainView: View {
    @StateObject var coordinator = MainCoordinator()
    @State var selectedTab: AppTab = .breeds
    
    public var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                coordinator
                    .buildCatListView()
                    .navigationTitle("Cats")
            }
            .tabItem {
                Label("Cats", systemImage: "cat")
            }
            .tag(AppTab.breeds)

            // MARK: - Tab 2: Add Cat
            // TODO: Replace placeholder with your AddCatStepperView
            NavigationStack {
                Text("Add New Cat")
                    .font(AppTheme.Fonts.title)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                    .navigationTitle("Add Cat")
            }
            .tabItem {
                Label("Add Cat", systemImage: "plus.circle")
            }.tag(AppTab.addCat)
        }
        .environment(\.selectedTab, $selectedTab)
        .tint(AppTheme.Colors.primary)
    }
}

#Preview {
    MainView()
}
