import SwiftUI

struct PointOfInterestCard: View {
    var poi: PointOfInterest

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            RoundedRectangle(cornerRadius: 8)
                .fill(BrandColors.secondary(colorScheme).opacity(0.2))
                .frame(width: 60, height: 60)
                .overlay {
                    Image(systemName: "photo")
                        .foregroundStyle(BrandColors.secondary(colorScheme))
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(poi.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(BrandColors.onSurface(colorScheme))
                Text(poi.description)
                    .font(.caption)
                    .foregroundStyle(BrandColors.secondary(colorScheme))
                    .lineLimit(2)
            }

            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
    }
}

#Preview {
    PointOfInterestCard(poi: MockData.pointsOfInterest[0])
}
