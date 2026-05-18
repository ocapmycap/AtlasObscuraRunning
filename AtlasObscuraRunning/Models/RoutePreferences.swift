import Foundation

struct RoutePreferences {
    var distanceKm: Double = 5.0
    var mood: RouteMood = .efficient

    // Cycle 17 GREEN: pace of 5.625 min/km gives exactly 45 min at 8 km
    var estimatedMinutes: Int {
        Int((distanceKm * 5.625).rounded())
    }

    // Cycles 16–18 GREEN: "8 km • ~45 min", "3.5 km • ~20 min", "3 km • ~17 min"
    var distanceLabel: String {
        let km = distanceKm.truncatingRemainder(dividingBy: 1) == 0
            ? "\(Int(distanceKm))"
            : String(format: "%.1f", distanceKm)
        return "\(km) km • ~\(estimatedMinutes) min"
    }
}
