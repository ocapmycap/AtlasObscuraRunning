import SwiftUI
import MapKit

struct RouteCandidateCard: View {
    var candidate: RouteCandidate
    var startLocation: StartLocation
    var onTap: () -> Void = {}

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 12) {
                mapThumbnail
                Text(candidate.name)
                    .font(.headline)
                    .foregroundStyle(BrandColors.onSurface(colorScheme))
                Text(candidate.distanceLabel)
                    .font(.subheadline)
                    .foregroundStyle(BrandColors.secondary(colorScheme))
                Text(candidate.summary)
                    .font(.subheadline)
                    .foregroundStyle(BrandColors.onSurface(colorScheme).opacity(0.8))
                    .lineLimit(2)
                tagsRow
            }
            .padding(16)
            .background(BrandColors.surface(colorScheme))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }

    private var mapThumbnail: some View {
        Map(position: .constant(.region(MKCoordinateRegion(
            center: startLocation.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        ))), interactionModes: []) {
            if !candidate.waypoints.isEmpty {
                MapPolyline(coordinates: candidate.waypoints)
                    .stroke(BrandColors.primary(colorScheme), style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
            }
        }
        .frame(height: 120)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var tagsRow: some View {
        HStack(spacing: 8) {
            ForEach(candidate.tags, id: \.self) { tag in
                Text(tag)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(BrandColors.onSurface(colorScheme))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(BrandColors.secondary(colorScheme).opacity(0.15))
                    .clipShape(Capsule())
            }
        }
    }
}

#Preview {
    RouteCandidateCard(
        candidate: MockData.routeCandidates[0],
        startLocation: MockData.startLocation
    )
    .padding()
}
