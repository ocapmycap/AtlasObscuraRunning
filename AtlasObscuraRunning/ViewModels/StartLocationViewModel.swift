import Foundation
import CoreLocation
import MapKit
import Observation

protocol Geocoding {
    func labelForLocation(_ location: CLLocation) async throws -> String?
}

struct MapKitGeocoder: Geocoding {
    func labelForLocation(_ location: CLLocation) async throws -> String? {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = "\(location.coordinate.latitude),\(location.coordinate.longitude)"
        request.region = MKCoordinateRegion(
            center: location.coordinate,
            latitudinalMeters: 1000,
            longitudinalMeters: 1000
        )
        let response = try await MKLocalSearch(request: request).start()
        return response.mapItems.first?.name
    }
}

@Observable
final class StartLocationViewModel {
    var startLocation: StartLocation
    private let geocoder: any Geocoding
    private let onContinue: (StartLocation) -> Void

    init(
        startLocation: StartLocation,
        geocoder: any Geocoding = MapKitGeocoder(),
        onContinue: @escaping (StartLocation) -> Void
    ) {
        self.startLocation = startLocation
        self.geocoder = geocoder
        self.onContinue = onContinue
    }

    func pinMoved(to coordinate: CLLocationCoordinate2D) async {
        startLocation.coordinate = coordinate
        let location = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        if let label = try? await geocoder.labelForLocation(location) {
            startLocation.label = label
        }
    }

    func continueWithCurrentLocation() {
        onContinue(startLocation)
    }
}
