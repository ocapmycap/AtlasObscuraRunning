import Foundation

struct RoutePreferences {
    var distanceKm: Double = 5.0
    var mood: RouteMood = .efficient

    var estimatedMinutes: Int {
        Int((distanceKm / 6.0) * 60)
    }
}
