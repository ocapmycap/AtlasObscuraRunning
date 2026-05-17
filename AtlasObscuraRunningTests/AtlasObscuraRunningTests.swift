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

// MARK: - Mock

final class MockLocationManager: LocationManaging {
    weak var delegate: (any CLLocationManagerDelegate)?
    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    private(set) var requestPermissionCalled = false
    private(set) var startUpdatingCalled = false

    func requestWhenInUseAuthorization() { requestPermissionCalled = true }
    func startUpdatingLocation() { startUpdatingCalled = true }
}
