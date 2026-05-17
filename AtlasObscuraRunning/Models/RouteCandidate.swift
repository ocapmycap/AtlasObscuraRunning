import Foundation
import CoreLocation

struct RouteCandidate: Identifiable {
    let id: UUID
    let name: String
    let distanceKm: Double
    let mood: RouteMood
    let summary: String
    let tags: [String]
    let pointsOfInterest: [PointOfInterest]
    let waypoints: [CLLocationCoordinate2D]

    var estimatedMinutes: Int {
        Int((distanceKm / 6.0) * 60)
    }
}
