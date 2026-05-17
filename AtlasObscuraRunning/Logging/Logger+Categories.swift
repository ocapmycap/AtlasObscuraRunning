import OSLog

extension Logger {
    private static let subsystem = Bundle.main.bundleIdentifier!

    /// CLLocationManager authorization changes and location updates.
    static let location = Logger(subsystem: subsystem, category: "location")

    /// Route generation lifecycle: preferences, generation state transitions, candidate selection.
    static let routing = Logger(subsystem: subsystem, category: "routing")

    /// AppRoute navigation path changes.
    static let navigation = Logger(subsystem: subsystem, category: "navigation")

    /// SwiftUI view appear / disappear events.
    static let viewCycle = Logger(subsystem: subsystem, category: "viewCycle")
}
