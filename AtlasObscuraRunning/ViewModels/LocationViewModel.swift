import Foundation
import CoreLocation
import Observation

// Seam for test injection; CLLocationManager satisfies this out of the box.
protocol LocationManaging: AnyObject {
    var delegate: (any CLLocationManagerDelegate)? { get set }
    var authorizationStatus: CLAuthorizationStatus { get }
    func requestWhenInUseAuthorization()
    func startUpdatingLocation()
}

extension CLLocationManager: LocationManaging {}

@Observable
final class LocationViewModel: NSObject {
    var authorizationStatus: CLAuthorizationStatus
    var currentLocation: CLLocationCoordinate2D?

    private var manager: any LocationManaging

    init(manager: any LocationManaging = CLLocationManager()) {
        self.authorizationStatus = manager.authorizationStatus
        self.manager = manager
        super.init()
        self.manager.delegate = self
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func startUpdating() {
        manager.startUpdatingLocation()
    }
}

extension LocationViewModel: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        // Read from the injected manager so tests can control the value directly.
        authorizationStatus = self.manager.authorizationStatus
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last?.coordinate
    }
}
