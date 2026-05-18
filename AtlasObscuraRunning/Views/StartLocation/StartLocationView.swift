import SwiftUI
import MapKit

struct StartLocationView: View {
    @Environment(\.colorScheme) var colorScheme

    @State private var vm: StartLocationViewModel
    @State private var cameraPosition: MapCameraPosition
    @State private var dragOffset: CGSize = .zero

    init(startLocation: StartLocation, onContinue: @escaping (StartLocation) -> Void = { _ in }) {
        _vm = State(initialValue: StartLocationViewModel(startLocation: startLocation, onContinue: onContinue))
        _cameraPosition = State(initialValue: .region(MKCoordinateRegion(
            center: startLocation.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )))
    }

    var body: some View {
        GeometryReader { geo in
            Map(position: $cameraPosition)
                .ignoresSafeArea()
                .overlay { pinOverlay(in: geo.size) }
                .overlay(alignment: .bottom) { continueCard }
                .toolbar(.hidden, for: .navigationBar)
        }
    }

    private func pinOverlay(in screenSize: CGSize) -> some View {
        VStack(spacing: 6) {
            Image(systemName: "mappin.circle.fill")
                .font(.system(size: 44))
                .foregroundStyle(BrandColors.accent(colorScheme))
                .shadow(color: .black.opacity(0.25), radius: 6, y: 3)
                .offset(dragOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = value.translation
                        }
                        .onEnded { value in
                            if let coord = coordinate(for: value.translation, in: screenSize) {
                                Task { await vm.pinMoved(to: coord) }
                                withAnimation(.easeOut(duration: 0.25)) {
                                    cameraPosition = .region(MKCoordinateRegion(
                                        center: coord,
                                        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                    ))
                                }
                            }
                            withAnimation(.spring(duration: 0.25)) {
                                dragOffset = .zero
                            }
                        }
                )

            Text(vm.startLocation.label)
                .font(.caption)
                .fontWeight(.semibold)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(BrandColors.surface(colorScheme))
                .foregroundStyle(BrandColors.onSurface(colorScheme))
                .clipShape(Capsule())
                .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
                .opacity(dragOffset == .zero ? 1 : 0)
        }
    }

    private var continueCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Starting from")
                    .font(.caption)
                    .foregroundStyle(BrandColors.secondary(colorScheme))
                Text(vm.startLocation.label)
                    .font(.headline)
                    .foregroundStyle(BrandColors.onSurface(colorScheme))
            }

            Button {
                vm.continueWithCurrentLocation()
            } label: {
                Text("Continue")
                    .font(.headline)
                    .foregroundStyle(BrandColors.surface(colorScheme))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(BrandColors.primary(colorScheme))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding(24)
        .background(BrandColors.surface(colorScheme))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: .black.opacity(0.12), radius: 16, y: -4)
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
    }

    // Converts a drag translation to a map coordinate by scaling against the current region span.
    private func coordinate(for translation: CGSize, in screenSize: CGSize) -> CLLocationCoordinate2D? {
        guard let region = cameraPosition.region else { return nil }
        let latOffset = -region.span.latitudeDelta * (translation.height / screenSize.height)
        let lonOffset = region.span.longitudeDelta * (translation.width / screenSize.width)
        return CLLocationCoordinate2D(
            latitude: region.center.latitude + latOffset,
            longitude: region.center.longitude + lonOffset
        )
    }
}

#Preview {
    StartLocationView(startLocation: MockData.startLocation)
}
