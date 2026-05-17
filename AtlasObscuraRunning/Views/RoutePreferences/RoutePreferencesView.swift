import SwiftUI

struct RoutePreferencesView: View {
    @Binding var preferences: RoutePreferences
    var onGenerate: () -> Void = {}

    var body: some View {
        // TODO: Implement distance slider + mood cards
        Text("Route Preferences")
    }
}

#Preview {
    @Previewable @State var prefs = RoutePreferences()
    RoutePreferencesView(preferences: $prefs)
}
