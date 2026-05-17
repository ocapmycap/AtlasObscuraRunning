import Foundation

enum RouteMood: String, CaseIterable, Identifiable {
    case efficient = "Efficient"
    case green = "Green"
    case waterfront = "Waterfront"

    var id: String { rawValue }

    var tagline: String {
        switch self {
        case .efficient: "Direct. Minimal turns."
        case .green:     "Parks, paths, quiet streets."
        case .waterfront: "Rivers, coastlines, promenades."
        }
    }
}
