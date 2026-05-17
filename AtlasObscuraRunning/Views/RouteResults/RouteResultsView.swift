import SwiftUI

struct RouteResultsView: View {
    var candidates: [RouteCandidate]
    var onSelect: (RouteCandidate) -> Void = { _ in }

    var body: some View {
        // TODO: Implement scrollable list of RouteCandidateCards
        Text("Route Results")
    }
}

#Preview {
    RouteResultsView(candidates: MockData.routeCandidates)
}
