import Testing
import CoreLocation
@testable import AtlasObscuraRunning

// MARK: - RouteViewModel

struct RouteViewModelTests {

    // Cycle 1
    @Test func hasNoCandidatesInitially() {
        let vm = RouteViewModel()
        #expect(vm.candidates.isEmpty)
    }

    // Cycle 2
    @Test func generationStateIsIdleInitially() {
        let vm = RouteViewModel()
        #expect(vm.generationState == .idle)
    }

    // Cycle 3
    @Test func select_setsSelectedCandidate() {
        let vm = RouteViewModel()
        let candidate = makeCandidate()
        vm.select(candidate)
        #expect(vm.selectedCandidate?.id == candidate.id)
    }

    // Cycle 4 — uses a long delay so state stays .generating during the assertion
    @Test func generateRoutes_setsGeneratingStateImmediately() {
        let vm = RouteViewModel(generateDelay: 60)
        vm.generateRoutes()
        #expect(vm.generationState == .generating)
    }

    // Cycle 5
    @Test func generateRoutes_populatesCandidatesAndSetsReady() async throws {
        let vm = RouteViewModel(generateDelay: 0.05)
        vm.generateRoutes()
        try await Task.sleep(for: .milliseconds(200))
        #expect(!vm.candidates.isEmpty)
        #expect(vm.generationState == .ready)
    }

    private func makeCandidate() -> RouteCandidate {
        RouteCandidate(
            id: UUID(), name: "Test Route", distanceKm: 5.0, mood: .efficient,
            summary: "", tags: [], pointsOfInterest: [], waypoints: []
        )
    }
}

// MARK: - LocationViewModel

struct LocationViewModelTests {

    // Cycle 6
    @Test func initialAuthorizationStatus_matchesMock() {
        let mock = MockLocationManager()
        mock.authorizationStatus = .notDetermined
        let vm = LocationViewModel(manager: mock)
        #expect(vm.authorizationStatus == .notDetermined)
    }

    // Cycle 7
    @Test func requestPermission_callsThroughToManager() {
        let mock = MockLocationManager()
        let vm = LocationViewModel(manager: mock)
        vm.requestPermission()
        #expect(mock.requestPermissionCalled)
    }

    // Cycle 8
    @Test func startUpdating_callsThroughToManager() {
        let mock = MockLocationManager()
        let vm = LocationViewModel(manager: mock)
        vm.startUpdating()
        #expect(mock.startUpdatingCalled)
    }

    // Cycle 9 — directly invoke the delegate method; VM reads from self.manager, not the passed CLLocationManager
    @Test func authorizationStatus_updatesWhenDelegateFires() {
        let mock = MockLocationManager()
        let vm = LocationViewModel(manager: mock)
        mock.authorizationStatus = .authorizedWhenInUse
        vm.locationManagerDidChangeAuthorization(CLLocationManager())
        #expect(vm.authorizationStatus == .authorizedWhenInUse)
    }

    // Cycle 10
    @Test func currentLocation_updatesWhenDelegateFires() {
        let mock = MockLocationManager()
        let vm = LocationViewModel(manager: mock)
        let location = CLLocation(latitude: 40.748817, longitude: -73.985428)
        vm.locationManager(CLLocationManager(), didUpdateLocations: [location])
        #expect(vm.currentLocation?.latitude == 40.748817)
    }
}

// MARK: - StartLocationViewModel

struct StartLocationViewModelTests {

    // Cycle 11 — initial value is preserved
    @Test func startLocation_matchesInitialValue() {
        let location = StartLocation(
            coordinate: CLLocationCoordinate2D(latitude: 40.748817, longitude: -73.985428),
            label: "New York"
        )
        let vm = StartLocationViewModel(startLocation: location, onContinue: { _ in })
        #expect(vm.startLocation.label == "New York")
        #expect(vm.startLocation.coordinate.latitude == 40.748817)
    }

    // Cycle 12 — dragging the pin updates the coordinate
    @Test func pinMoved_updatesCoordinate() async {
        let initial = StartLocation(
            coordinate: CLLocationCoordinate2D(latitude: 40.748817, longitude: -73.985428),
            label: "NYC"
        )
        let vm = StartLocationViewModel(
            startLocation: initial,
            geocoder: MockGeocoder(result: "Anywhere"),
            onContinue: { _ in }
        )
        await vm.pinMoved(to: CLLocationCoordinate2D(latitude: 40.7580, longitude: -73.9855))
        #expect(vm.startLocation.coordinate.latitude == 40.7580)
        #expect(vm.startLocation.coordinate.longitude == -73.9855)
    }

    // Cycle 13 — successful geocode updates the location label
    @Test func pinMoved_updatesLabelFromGeocode() async {
        let initial = StartLocation(
            coordinate: CLLocationCoordinate2D(latitude: 40.748817, longitude: -73.985428),
            label: "Old Label"
        )
        let vm = StartLocationViewModel(
            startLocation: initial,
            geocoder: MockGeocoder(result: "Times Square"),
            onContinue: { _ in }
        )
        await vm.pinMoved(to: CLLocationCoordinate2D(latitude: 40.7580, longitude: -73.9855))
        #expect(vm.startLocation.label == "Times Square")
    }

    // Cycle 14 — geocode failure leaves the label unchanged
    @Test func pinMoved_leavesLabelUnchangedOnGeocodeFailure() async {
        let initial = StartLocation(
            coordinate: CLLocationCoordinate2D(latitude: 40.748817, longitude: -73.985428),
            label: "Kept Label"
        )
        let vm = StartLocationViewModel(
            startLocation: initial,
            geocoder: MockGeocoder(shouldThrow: true),
            onContinue: { _ in }
        )
        await vm.pinMoved(to: CLLocationCoordinate2D(latitude: 40.7580, longitude: -73.9855))
        #expect(vm.startLocation.label == "Kept Label")
    }

    // Cycle 15 — tapping Continue passes the current StartLocation to the callback
    @Test func continueWithCurrentLocation_callsOnContinue() {
        let location = StartLocation(
            coordinate: CLLocationCoordinate2D(latitude: 40.748817, longitude: -73.985428),
            label: "NYC"
        )
        var received: StartLocation?
        let vm = StartLocationViewModel(startLocation: location, onContinue: { received = $0 })
        vm.continueWithCurrentLocation()
        #expect(received?.label == "NYC")
    }
}

// MARK: - RoutePreferences

struct RoutePreferencesTests {

    // Cycle 16 — whole-number distance formats without decimal, minutes correct
    @Test func distanceLabel_wholeKm() {
        let prefs = RoutePreferences(distanceKm: 8.0, mood: .efficient)
        #expect(prefs.distanceLabel == "8 km • ~45 min")
    }

    // Cycle 17 — decimal distance shows one decimal place
    @Test func distanceLabel_decimalKm() {
        let prefs = RoutePreferences(distanceKm: 3.5, mood: .efficient)
        #expect(prefs.distanceLabel == "3.5 km • ~20 min")
    }

    // Cycle 18 — minimum distance, no trailing .0
    @Test func distanceLabel_minimumKm() {
        let prefs = RoutePreferences(distanceKm: 3.0, mood: .efficient)
        #expect(prefs.distanceLabel == "3 km • ~17 min")
    }
}

// MARK: - MockGeocoder

final class MockGeocoder: Geocoding {
    private let result: String?
    private let shouldThrow: Bool

    init(result: String? = nil, shouldThrow: Bool = false) {
        self.result = result
        self.shouldThrow = shouldThrow
    }

    func labelForLocation(_ location: CLLocation) async throws -> String? {
        if shouldThrow { throw NSError(domain: "MockGeocoderError", code: 0) }
        return result
    }
}

// MARK: - Mock

final class MockLocationManager: LocationManaging {
    weak var delegate: (any CLLocationManagerDelegate)?
    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    private(set) var requestPermissionCalled = false
    private(set) var startUpdatingCalled = false

    func requestWhenInUseAuthorization() { requestPermissionCalled = true }
    func startUpdatingLocation() { startUpdatingCalled = true }
}
