import SwiftUI
import MapKit

struct RouteDetailView: View {
    var candidate: RouteCandidate

    var body: some View {
        // TODO: Implement large map, route overlay, elevation preview, WhatYoullPass list
        Text(candidate.name)
    }
}

#Preview {
    RouteDetailView(candidate: MockData.routeCandidates[2])
}
