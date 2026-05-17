import SwiftUI

struct RouteCandidateCard: View {
    var candidate: RouteCandidate
    var onTap: () -> Void = {}

    var body: some View {
        // TODO: Implement editorial card with name, distance, time, summary, tags, map thumbnail
        Text(candidate.name)
    }
}

#Preview {
    RouteCandidateCard(candidate: MockData.routeCandidates[0])
        .padding()
}
