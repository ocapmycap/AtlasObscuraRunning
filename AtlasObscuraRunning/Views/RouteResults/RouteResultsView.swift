import SwiftUI

struct RouteResultsView: View {
    var candidates: [RouteCandidate]
    var startLocation: StartLocation
    var onSelect: (RouteCandidate) -> Void = { _ in }

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(candidates) { candidate in
                        RouteCandidateCard(
                            candidate: candidate,
                            startLocation: startLocation,
                            onTap: { onSelect(candidate) }
                        )
                    }
                }
                .padding(16)
            }
        }
        .background(BrandColors.surface(colorScheme))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("\(candidates.count) routes from")
                .font(.subheadline)
                .foregroundStyle(BrandColors.secondary(colorScheme))
            Text(startLocation.label)
                .font(.title2.weight(.bold))
                .foregroundStyle(BrandColors.onSurface(colorScheme))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 16)
        .background(BrandColors.surface(colorScheme))
    }
}

#Preview {
    NavigationStack {
        RouteResultsView(
            candidates: MockData.routeCandidates,
            startLocation: MockData.startLocation
        )
    }
}
