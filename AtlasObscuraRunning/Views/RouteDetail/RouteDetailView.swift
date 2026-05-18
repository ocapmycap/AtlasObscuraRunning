import SwiftUI
import MapKit

struct RouteDetailView: View {
    var candidate: RouteCandidate
    var startLocation: StartLocation

    @Environment(\.colorScheme) var colorScheme
    @State private var routeProgress: Double = 0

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
        .safeAreaInset(edge: .bottom) { startRunButton }
        .navigationTitle(candidate.name)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5)) {
                routeProgress = 1.0
            }
        }
    }

    private var mapSection: some View {
        Map(position: .constant(.region(routeRegion)), interactionModes: []) {
            if interpolatedRouteCoordinates.count >= 2 {
                MapPolyline(coordinates: interpolatedRouteCoordinates)
                    .stroke(BrandColors.primary(colorScheme), style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
            }
            ForEach(candidate.pointsOfInterest) { poi in
                Annotation(poi.name, coordinate: poi.coordinate, anchor: .bottom) {
                    Image(systemName: "star.circle.fill")
                        .font(.title3)
                        .foregroundStyle(BrandColors.accent(colorScheme))
                        .background(.white)
                        .clipShape(Circle())
                }
            }
        }
        .overlay(alignment: .bottom) { statsOverlay }
    }

    // Interpolates between waypoints so the draw-on animates smoothly within each segment.
    private var interpolatedRouteCoordinates: [CLLocationCoordinate2D] {
        let waypoints = candidate.waypoints
        guard waypoints.count >= 2, routeProgress > 0 else { return [] }
        let totalSegments = Double(waypoints.count - 1)
        let drawn = min(routeProgress * totalSegments, totalSegments)
        let fullSegments = Int(drawn)
        let fraction = drawn - Double(fullSegments)
        var result = Array(waypoints.prefix(fullSegments + 1))
        if fraction > 0, fullSegments < waypoints.count - 1 {
            let a = waypoints[fullSegments]
            let b = waypoints[fullSegments + 1]
            result.append(CLLocationCoordinate2D(
                latitude:  a.latitude  + (b.latitude  - a.latitude)  * fraction,
                longitude: a.longitude + (b.longitude - a.longitude) * fraction
            ))
        }
        return result
    }

    private var routeRegion: MKCoordinateRegion {
        let waypoints = candidate.waypoints
        guard !waypoints.isEmpty else {
            return MKCoordinateRegion(
                center: startLocation.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.04, longitudeDelta: 0.04)
            )
        }
        let lats = waypoints.map(\.latitude)
        let lons = waypoints.map(\.longitude)
        let center = CLLocationCoordinate2D(
            latitude: ((lats.min()! + lats.max()!) / 2),
            longitude: ((lons.min()! + lons.max()!) / 2)
        )
        return MKCoordinateRegion(
            center: center,
            span: MKCoordinateSpan(
                latitudeDelta: (lats.max()! - lats.min()!) * 1.5,
                longitudeDelta: (lons.max()! - lons.min()!) * 1.5
            )
        )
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
        Button { openInMaps() } label: {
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

    private func openInMaps() {
        let destination = MKMapItem(placemark: MKPlacemark(coordinate: startLocation.coordinate))
        destination.name = "Start: \(candidate.name)"
        MKMapItem.openMaps(with: [.forCurrentLocation(), destination], launchOptions: [
            MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeWalking
        ])
    }
}

#Preview {
    RouteDetailView(
        candidate: MockData.routeCandidates[2],
        startLocation: MockData.startLocation
    )
}
