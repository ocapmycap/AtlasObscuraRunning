import SwiftUI
import MapKit

struct StartLocationView: View {
    var startLocation: StartLocation
    var onContinue: (StartLocation) -> Void = { _ in }

    var body: some View {
        // TODO: Implement map + draggable pin
        Text("Start Location")
    }
}

#Preview {
    StartLocationView(startLocation: MockData.startLocation)
}
