import SwiftUI
import MapKit

struct RouteGenerationView: View {
    var startLocation: StartLocation
    var preferences: RoutePreferences

    var body: some View {
        // TODO: Implement map-focused loading state with animated route traces
        Text("Generating Routes…")
    }
}

#Preview {
    RouteGenerationView(
        startLocation: MockData.startLocation,
        preferences: RoutePreferences()
    )
}
