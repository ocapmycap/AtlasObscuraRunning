import SwiftUI

struct PermissionsView: View {
    var onAllowTapped: () -> Void = {}

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack {
            BrandColors.surface(colorScheme).ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                Image(systemName: "map.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(BrandColors.primary(colorScheme))
                    .padding(.bottom, 40)

                Text("Start from where you are.")
                    .font(.title2.bold())
                    .foregroundStyle(BrandColors.onSurface(colorScheme))
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 12)

                Text("We need your location to build a running route from right here.")
                    .font(.body)
                    .foregroundStyle(BrandColors.onSurface(colorScheme).opacity(0.65))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                Spacer()

                Button {
                    onAllowTapped()
                } label: {
                    Text("Allow Location")
                        .font(.headline)
                        .foregroundStyle(BrandColors.surface(colorScheme))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(BrandColors.primary(colorScheme))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 48)
            }
        }
    }
}

#Preview {
    PermissionsView()
}
