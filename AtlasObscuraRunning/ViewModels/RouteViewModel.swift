import Foundation
import Observation

enum RouteGenerationState: Equatable {
    case idle
    case generating
    case ready
}

@Observable
final class RouteViewModel {
    var preferences: RoutePreferences = RoutePreferences()
    var candidates: [RouteCandidate] = []
    var selectedCandidate: RouteCandidate?
    var generationState: RouteGenerationState = .idle

    private let generateDelay: TimeInterval

    init(generateDelay: TimeInterval = 2.0) {
        self.generateDelay = generateDelay
    }

    func generateRoutes() {
        generationState = .generating
        DispatchQueue.main.asyncAfter(deadline: .now() + generateDelay) {
            self.candidates = MockData.routeCandidates
            self.generationState = .ready
        }
    }

    func select(_ candidate: RouteCandidate) {
        selectedCandidate = candidate
    }
}
