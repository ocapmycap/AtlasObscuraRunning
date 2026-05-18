import SwiftUI
import MapKit

struct RouteGenerationView: View {
    var startLocation: StartLocation
    var preferences: RoutePreferences
    var generationState: RouteGenerationState = .generating
    var onComplete: () -> Void = {}

    @State private var cameraPosition: MapCameraPosition
    @State private var ringScale: Double = 1.0
    @State private var ringOpacity: Double = 1.0
    @Environment(\.colorScheme) var colorScheme

    init(
        startLocation: StartLocation,
        preferences: RoutePreferences,
        generationState: RouteGenerationState = .generating,
        onComplete: @escaping () -> Void = {}
    ) {
        self.startLocation = startLocation
        self.preferences = preferences
        self.generationState = generationState
        self.onComplete = onComplete
        _cameraPosition = State(initialValue: .region(MKCoordinateRegion(
            center: startLocation.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.04, longitudeDelta: 0.04)
        )))
    }

    var body: some View {
        Map(position: $cameraPosition)
            .ignoresSafeArea()
            .overlay { pulsingIndicator }
            .overlay(alignment: .bottom) { statusCard }
            .toolbar(.hidden, for: .navigationBar)
            .onAppear {
                withAnimation(.easeOut(duration: 1.1).repeatForever(autoreverses: false)) {
                    ringScale = 2.4
                    ringOpacity = 0
                }
            }
            .onChange(of: generationState) { _, state in
                if state == .ready { onComplete() }
            }
    }

    private var pulsingIndicator: some View {
        ZStack {
            Circle()
                .stroke(BrandColors.primary(colorScheme), lineWidth: 2)
                .frame(width: 40, height: 40)
                .scaleEffect(ringScale)
                .opacity(ringOpacity)
            Circle()
                .fill(BrandColors.primary(colorScheme))
                .frame(width: 14, height: 14)
        }
    }

    private var statusCard: some View {
        Text("Finding your route…")
            .font(.title3.weight(.semibold))
            .foregroundStyle(BrandColors.onSurface(colorScheme))
            .padding(.horizontal, 32)
            .padding(.vertical, 20)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .padding(.bottom, 48)
    }
}

#Preview {
    RouteGenerationView(
        startLocation: MockData.startLocation,
        preferences: RoutePreferences()
    )
}
