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
                Text(distanceLabel)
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
            span: MKCoordinateSpan(latitudeDelta: 0.04, longitudeDelta: 0.04)
        ))), interactionModes: [])
        .frame(height: 120)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var distanceLabel: String {
        let km = candidate.distanceKm.truncatingRemainder(dividingBy: 1) == 0
            ? "\(Int(candidate.distanceKm))"
            : String(format: "%.1f", candidate.distanceKm)
        return "\(km) km • ~\(candidate.estimatedMinutes) min"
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
