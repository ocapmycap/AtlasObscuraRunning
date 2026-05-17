import Foundation
import CoreLocation

enum MockData {
    static let startLocation = StartLocation(
        coordinate: CLLocationCoordinate2D(latitude: 40.7580, longitude: -73.9855),
        label: "Times Square"
    )

    static let pointsOfInterest: [PointOfInterest] = [
        PointOfInterest(id: UUID(), name: "Hidden Courtyard Café", description: "A tucked-away courtyard that locals guard jealously.", coordinate: CLLocationCoordinate2D(latitude: 40.7590, longitude: -73.9840)),
        PointOfInterest(id: UUID(), name: "Old Observatory", description: "19th-century telescope dome, now a quirky reading room.", coordinate: CLLocationCoordinate2D(latitude: 40.7610, longitude: -73.9820)),
        PointOfInterest(id: UUID(), name: "Riverside Sculpture", description: "Abstract steel figure that faces the water at dawn.", coordinate: CLLocationCoordinate2D(latitude: 40.7570, longitude: -73.9870)),
        PointOfInterest(id: UUID(), name: "Abandoned Rail Station", description: "Platforms frozen in 1954, vines reclaiming the columns.", coordinate: CLLocationCoordinate2D(latitude: 40.7600, longitude: -73.9860)),
        PointOfInterest(id: UUID(), name: "Rooftop Garden Bridge", description: "A pedestrian bridge planted with wildflowers and ferns.", coordinate: CLLocationCoordinate2D(latitude: 40.7620, longitude: -73.9830)),
    ]

    static let routeCandidates: [RouteCandidate] = [
        RouteCandidate(
            id: UUID(),
            name: "The Quiet Loop",
            distanceKm: 7.2,
            mood: .efficient,
            summary: "Steady residential loop through grid streets with clean sightlines and minimal crossings.",
            tags: ["Quiet", "Flat", "Efficient"],
            pointsOfInterest: [pointsOfInterest[0], pointsOfInterest[3]],
            waypoints: []
        ),
        RouteCandidate(
            id: UUID(),
            name: "The Green Circuit",
            distanceKm: 8.5,
            mood: .green,
            summary: "Winding path through parks and tree-lined avenues with dappled morning light.",
            tags: ["Green", "Scenic", "Quiet"],
            pointsOfInterest: [pointsOfInterest[1], pointsOfInterest[4]],
            waypoints: []
        ),
        RouteCandidate(
            id: UUID(),
            name: "The River Run",
            distanceKm: 9.1,
            mood: .waterfront,
            summary: "Quiet waterfront loop with sunrise views along the river path.",
            tags: ["Waterfront", "Scenic", "Breezy"],
            pointsOfInterest: [pointsOfInterest[2], pointsOfInterest[0], pointsOfInterest[4]],
            waypoints: []
        ),
    ]
}
