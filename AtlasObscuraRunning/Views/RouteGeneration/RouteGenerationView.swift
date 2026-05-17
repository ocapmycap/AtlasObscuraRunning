import SwiftUI
import MapKit

struct RouteGenerationView: View {
    var startLocation: StartLocation
    var preferences: RoutePreferences
    var isGenerating: Bool = true
    var onComplete: () -> Void = {}

    var body: some View {
        // TODO: Implement map-focused loading state with animated route traces
        Text("Generating Routes…")
            .onChange(of: isGenerating) { _, newValue in
                if !newValue { onComplete() }
            }
    }
}

#Preview {
    RouteGenerationView(
        startLocation: MockData.startLocation,
        preferences: RoutePreferences()
    )
}
