import SwiftUI
import MapKit

struct RouteDetailView: View {
    var candidate: RouteCandidate
    var startLocation: StartLocation

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 0) {
                mapSection
                    .frame(height: geo.size.height * 0.55)
                ScrollView {
                    whatYoullPass
                }
            }
        }
        .ignoresSafeArea(edges: .top)
        .safeAreaInset(edge: .bottom) { startRunButton }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var mapSection: some View {
        Map(position: .constant(.region(MKCoordinateRegion(
            center: startLocation.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.04, longitudeDelta: 0.04)
        ))), interactionModes: [])
        .overlay(alignment: .bottom) { statsOverlay }
    }

    private var statsOverlay: some View {
        LinearGradient(
            colors: [.clear, .black.opacity(0.55)],
            startPoint: .top,
            endPoint: .bottom
        )
        .frame(height: 80)
        .overlay(alignment: .bottom) {
            HStack(alignment: .firstTextBaseline) {
                Text(candidate.name)
                    .font(.headline)
                    .foregroundStyle(.white)
                Spacer()
                Text(candidate.distanceLabel)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)
        }
    }

    private var whatYoullPass: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("What you'll pass")
                .font(.title3.weight(.semibold))
                .foregroundStyle(BrandColors.onSurface(colorScheme))
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 8)

            ForEach(Array(candidate.pointsOfInterest.enumerated()), id: \.element.id) { index, poi in
                PointOfInterestCard(poi: poi)
                if index < candidate.pointsOfInterest.count - 1 {
                    Divider()
                        .padding(.leading, 96)
                }
            }
        }
    }

    private var startRunButton: some View {
        Button { } label: {
            Text("Start Run")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(BrandColors.accent(colorScheme))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(BrandColors.surface(colorScheme))
    }
}

#Preview {
    RouteDetailView(
        candidate: MockData.routeCandidates[2],
        startLocation: MockData.startLocation
    )
}
