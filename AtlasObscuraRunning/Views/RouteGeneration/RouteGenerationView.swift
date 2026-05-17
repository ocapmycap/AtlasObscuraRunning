import SwiftUI
import MapKit

struct RouteGenerationView: View {
    var startLocation: StartLocation
    var preferences: RoutePreferences
    var generationState: RouteGenerationState = .generating
    var onComplete: () -> Void = {}

    var body: some View {
        // TODO: Implement map-focused loading state with animated route traces
        Text("Generating Routes…")
            .onChange(of: generationState) { _, state in
                if state == .ready { onComplete() }
            }
    }
}

#Preview {
    RouteGenerationView(
        startLocation: MockData.startLocation,
        preferences: RoutePreferences()
    )
}
