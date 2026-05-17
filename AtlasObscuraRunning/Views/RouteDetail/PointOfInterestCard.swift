import SwiftUI

struct PointOfInterestCard: View {
    var poi: PointOfInterest

    var body: some View {
        // TODO: Implement compact editorial card with photo thumbnail and short description
        Text(poi.name)
    }
}

#Preview {
    PointOfInterestCard(poi: MockData.pointsOfInterest[0])
        .padding()
}
