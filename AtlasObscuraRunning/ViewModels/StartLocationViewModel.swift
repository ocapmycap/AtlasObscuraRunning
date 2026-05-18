import Foundation
import CoreLocation
import Observation

// Cycle 11 GREEN: hold startLocation from init
// Cycle 13 GREEN: Geocoding protocol added — returns a label string directly, hiding CLPlacemark complexity
protocol Geocoding {
    func labelForLocation(_ location: CLLocation) async throws -> String?
}

extension CLGeocoder: Geocoding {
    func labelForLocation(_ location: CLLocation) async throws -> String? {
        try await withCheckedThrowingContinuation { continuation in
            reverseGeocodeLocation(location) { placemarks, error in
                if let error { continuation.resume(throwing: error) }
                else { continuation.resume(returning: placemarks?.first?.name) }
            }
        }
    }
}

@Observable
final class StartLocationViewModel {
    var startLocation: StartLocation
    private let geocoder: any Geocoding
    private let onContinue: (StartLocation) -> Void

    init(
        startLocation: StartLocation,
        geocoder: any Geocoding = CLGeocoder(),
        onContinue: @escaping (StartLocation) -> Void
    ) {
        self.startLocation = startLocation
        self.geocoder = geocoder
        self.onContinue = onContinue
    }

    // Cycle 12 GREEN: update coordinate
    // Cycle 13 GREEN: geocode and update label; Cycle 14: try? silences throw, leaving label unchanged
    func pinMoved(to coordinate: CLLocationCoordinate2D) async {
        startLocation.coordinate = coordinate
        let location = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        if let label = try? await geocoder.labelForLocation(location) {
            startLocation.label = label
        }
    }

    // Cycle 15 GREEN: call through to onContinue
    func continueWithCurrentLocation() {
        onContinue(startLocation)
    }
}
