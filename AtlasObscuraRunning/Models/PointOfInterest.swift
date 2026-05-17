import Foundation
import CoreLocation

struct PointOfInterest: Identifiable {
    let id: UUID
    let name: String
    let description: String
    let coordinate: CLLocationCoordinate2D
    // TODO: Add imageName or remote URL for photo thumbnail
}
