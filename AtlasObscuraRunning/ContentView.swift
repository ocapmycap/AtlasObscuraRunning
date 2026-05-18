import SwiftUI
import CoreLocation

enum AppRoute: Hashable {
    case routePreferences
    case routeGeneration
    case routeResults
    case routeDetail
}

struct ContentView: View {
    @State private var locationViewModel = LocationViewModel()
    @State private var routeViewModel = RouteViewModel()
    @State private var navigationPath: [AppRoute] = []
    @State private var startLocation: StartLocation = MockData.startLocation

    var body: some View {
        @Bindable var routeVM = routeViewModel

        if locationViewModel.authorizationStatus == .notDetermined {
            PermissionsView(onAllowTapped: { locationViewModel.requestPermission() })
        } else {
            NavigationStack(path: $navigationPath) {
                StartLocationView(
                    startLocation: startLocation,
                    onContinue: { updated in
                        startLocation = updated
                        navigationPath.append(.routePreferences)
                    }
                )
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .routePreferences:
                        RoutePreferencesView(
                            preferences: $routeVM.preferences,
                            onGenerate: {
                                routeViewModel.generateRoutes()
                                navigationPath.append(.routeGeneration)
                            }
                        )
                    case .routeGeneration:
                        RouteGenerationView(
                            startLocation: startLocation,
                            preferences: routeViewModel.preferences,
                            generationState: routeViewModel.generationState,
                            onComplete: {
                                navigationPath.append(.routeResults)
                            }
                        )
                    case .routeResults:
                        RouteResultsView(
                            candidates: routeViewModel.candidates,
                            startLocation: startLocation,
                            onSelect: { candidate in
                                routeViewModel.select(candidate)
                                navigationPath.append(.routeDetail)
                            }
                        )
                    case .routeDetail:
                        if let candidate = routeViewModel.selectedCandidate {
                            RouteDetailView(candidate: candidate, startLocation: startLocation)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
