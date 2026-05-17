import SwiftUI

struct MoodCard: View {
    var mood: RouteMood
    var selectedMood: RouteMood
    var onTap: () -> Void = {}

    private var isSelected: Bool { mood == selectedMood }

    var body: some View {
        // TODO: Implement mood card with title, tagline, and selection state
        Text(mood.rawValue)
    }
}

#Preview {
    HStack {
        MoodCard(mood: .efficient, selectedMood: .efficient)
        MoodCard(mood: .green, selectedMood: .efficient)
        MoodCard(mood: .waterfront, selectedMood: .efficient)
    }
    .padding()
}
