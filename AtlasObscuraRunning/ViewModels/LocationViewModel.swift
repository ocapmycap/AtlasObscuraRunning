import Foundation
import CoreLocation
import Observation
import OSLog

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
        Logger.location.info("LocationViewModel initialized — status: \(self.authorizationStatus.logDescription, privacy: .public)")
    }

    func requestPermission() {
      Logger.location.info("requestPermission() called — current status: \(self.authorizationStatus.logDescription, privacy: .public)")
        manager.requestWhenInUseAuthorization()
    }

    func startUpdating() {
        Logger.location.info("startUpdating() called")
        manager.startUpdatingLocation()
    }
}

extension LocationViewModel: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let previous = authorizationStatus
        authorizationStatus = self.manager.authorizationStatus
      Logger.location.info("Authorization changed: \(previous.logDescription, privacy: .public) → \(self.authorizationStatus.logDescription, privacy: .public)")
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last?.coordinate
        if let coord = currentLocation {
            Logger.location.debug("Location updated: \(coord.latitude, privacy: .private), \(coord.longitude, privacy: .private)")
        }
    }
}

private extension CLAuthorizationStatus {
    var logDescription: String {
        switch self {
        case .notDetermined:      return "notDetermined"
        case .restricted:         return "restricted"
        case .denied:             return "denied"
        case .authorizedAlways:   return "authorizedAlways"
        case .authorizedWhenInUse: return "authorizedWhenInUse"
        @unknown default:         return "unknown(\(rawValue))"
        }
    }
}
