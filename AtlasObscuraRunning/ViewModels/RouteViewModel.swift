import Foundation
import Observation

@Observable
final class RouteViewModel {
    var preferences: RoutePreferences = RoutePreferences()
    var candidates: [RouteCandidate] = []
    var selectedCandidate: RouteCandidate?
    var isGenerating: Bool = false

    func generateRoutes() {
        isGenerating = true
        // TODO: Replace with real route generation
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.candidates = MockData.routeCandidates
            self.isGenerating = false
        }
    }

    func select(_ candidate: RouteCandidate) {
        selectedCandidate = candidate
    }
}
