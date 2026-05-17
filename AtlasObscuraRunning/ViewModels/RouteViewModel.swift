import Foundation
import Observation

@Observable
final class RouteViewModel {
    var preferences: RoutePreferences = RoutePreferences()
    var candidates: [RouteCandidate] = []
    var selectedCandidate: RouteCandidate?
    var isGenerating: Bool = false

    private let generateDelay: TimeInterval

    init(generateDelay: TimeInterval = 2.0) {
        self.generateDelay = generateDelay
    }

    func generateRoutes() {
        isGenerating = true
        DispatchQueue.main.asyncAfter(deadline: .now() + generateDelay) {
            self.candidates = MockData.routeCandidates
            self.isGenerating = false
        }
    }

    func select(_ candidate: RouteCandidate) {
        selectedCandidate = candidate
    }
}
