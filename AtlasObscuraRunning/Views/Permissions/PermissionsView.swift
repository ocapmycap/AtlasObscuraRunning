import SwiftUI

struct PermissionsView: View {
    var onPermissionGranted: () -> Void = {}

    var body: some View {
        // TODO: Implement permissions modal (Step 3)
        VStack {
            Text("Permissions")
            Button("Allow Location") { onPermissionGranted() }
        }
    }
}

#Preview {
    PermissionsView()
}
