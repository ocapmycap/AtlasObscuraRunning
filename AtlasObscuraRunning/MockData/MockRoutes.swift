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

    // Midtown grid loop — north on 7th Ave, across 57th, south on 5th, back along 42nd
    private static let quietLoopWaypoints: [CLLocationCoordinate2D] = [
        .init(latitude: 40.7580, longitude: -73.9855),
        .init(latitude: 40.7640, longitude: -73.9855),
        .init(latitude: 40.7680, longitude: -73.9800),
        .init(latitude: 40.7680, longitude: -73.9720),
        .init(latitude: 40.7620, longitude: -73.9720),
        .init(latitude: 40.7520, longitude: -73.9720),
        .init(latitude: 40.7520, longitude: -73.9855),
        .init(latitude: 40.7580, longitude: -73.9855),
    ]

    // Lower Central Park loop — Columbus Circle, south park path, back via Midtown East
    private static let greenCircuitWaypoints: [CLLocationCoordinate2D] = [
        .init(latitude: 40.7580, longitude: -73.9855),
        .init(latitude: 40.7630, longitude: -73.9895),
        .init(latitude: 40.7680, longitude: -73.9900),
        .init(latitude: 40.7750, longitude: -73.9820),
        .init(latitude: 40.7780, longitude: -73.9720),
        .init(latitude: 40.7750, longitude: -73.9640),
        .init(latitude: 40.7680, longitude: -73.9650),
        .init(latitude: 40.7600, longitude: -73.9710),
        .init(latitude: 40.7580, longitude: -73.9855),
    ]

    // Hudson River waterfront — west to the Hudson, south along the river path, back east
    private static let riverRunWaypoints: [CLLocationCoordinate2D] = [
        .init(latitude: 40.7580, longitude: -73.9855),
        .init(latitude: 40.7555, longitude: -73.9930),
        .init(latitude: 40.7530, longitude: -74.0000),
        .init(latitude: 40.7495, longitude: -74.0050),
        .init(latitude: 40.7450, longitude: -74.0060),
        .init(latitude: 40.7420, longitude: -74.0030),
        .init(latitude: 40.7430, longitude: -73.9960),
        .init(latitude: 40.7470, longitude: -73.9890),
        .init(latitude: 40.7530, longitude: -73.9855),
        .init(latitude: 40.7580, longitude: -73.9855),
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
            waypoints: quietLoopWaypoints
        ),
        RouteCandidate(
            id: UUID(),
            name: "The Green Circuit",
            distanceKm: 8.5,
            mood: .green,
            summary: "Winding path through parks and tree-lined avenues with dappled morning light.",
            tags: ["Green", "Scenic", "Quiet"],
            pointsOfInterest: [pointsOfInterest[1], pointsOfInterest[4]],
            waypoints: greenCircuitWaypoints
        ),
        RouteCandidate(
            id: UUID(),
            name: "The River Run",
            distanceKm: 9.1,
            mood: .waterfront,
            summary: "Quiet waterfront loop with sunrise views along the river path.",
            tags: ["Waterfront", "Scenic", "Breezy"],
            pointsOfInterest: [pointsOfInterest[2], pointsOfInterest[0], pointsOfInterest[4]],
            waypoints: riverRunWaypoints
        ),
    ]
}
