import SwiftUI

struct RoutePreferencesView: View {
    @Environment(\.colorScheme) var colorScheme

    @Binding var preferences: RoutePreferences
    var onGenerate: () -> Void = {}

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    distanceSection
                    moodSection
                }
                .padding(24)
            }

            generateButton
                .padding(24)
        }
        .background(BrandColors.surface(colorScheme))
        .navigationTitle("Your Run")
        .navigationBarTitleDisplayMode(.large)
    }

    private var distanceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(preferences.distanceLabel)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(BrandColors.onSurface(colorScheme))

            Slider(value: $preferences.distanceKm, in: 3...15, step: 0.5)
                .tint(BrandColors.primary(colorScheme))
        }
    }

    private var moodSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Mood")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(BrandColors.secondary(colorScheme))
                .textCase(.uppercase)
                .tracking(1.2)

            HStack(spacing: 12) {
                ForEach(RouteMood.allCases) { mood in
                    MoodCard(
                        mood: mood,
                        selectedMood: preferences.mood,
                        onTap: { preferences.mood = mood }
                    )
                }
            }
        }
    }

    private var generateButton: some View {
        Button(action: onGenerate) {
            Text("Generate Routes")
                .font(.headline)
                .foregroundStyle(BrandColors.surface(colorScheme))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(BrandColors.accent(colorScheme))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    @Previewable @State var prefs = RoutePreferences()
    NavigationStack {
        RoutePreferencesView(preferences: $prefs)
    }
}
