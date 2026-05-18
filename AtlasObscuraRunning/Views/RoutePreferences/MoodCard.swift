import SwiftUI

struct MoodCard: View {
    @Environment(\.colorScheme) var colorScheme

    var mood: RouteMood
    var selectedMood: RouteMood
    var onTap: () -> Void = {}

    private var isSelected: Bool { mood == selectedMood }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 6) {
                Text(mood.rawValue)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(mood.tagline)
                    .font(.caption2)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(isSelected ? BrandColors.primary(colorScheme) : BrandColors.surface(colorScheme))
            .foregroundStyle(isSelected ? BrandColors.surface(colorScheme) : BrandColors.onSurface(colorScheme))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(
                        isSelected ? Color.clear : BrandColors.secondary(colorScheme),
                        lineWidth: 1.5
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HStack(spacing: 12) {
        MoodCard(mood: .efficient, selectedMood: .efficient)
        MoodCard(mood: .green, selectedMood: .efficient)
        MoodCard(mood: .waterfront, selectedMood: .efficient)
    }
    .padding()
}
