import SwiftUI

struct MoodCard: View {
    var mood: RouteMood
    var isSelected: Bool
    var onTap: () -> Void = {}

    var body: some View {
        // TODO: Implement mood card with title, tagline, and selection state
        Text(mood.rawValue)
    }
}

#Preview {
    HStack {
        MoodCard(mood: .efficient, isSelected: true)
        MoodCard(mood: .green, isSelected: false)
        MoodCard(mood: .waterfront, isSelected: false)
    }
    .padding()
}
