import SwiftUI
import UIKit

// All colors are anchored to the Atlas Obscura brand green (H: 0.454, 163.6°).
// Accent is a warm amber (H: 0.085) — the editorial complement to deep forest green.
@MainActor
enum BrandColors {

    // The Atlas Obscura forest green. Use for primary buttons, active states, key UI chrome.
    static func primary(_ scheme: ColorScheme) -> Color {
        switch scheme {
        case .light:
            Color(UIColor(hue: 0.454, saturation: 0.710, brightness: 0.365, alpha: 1.0))
        case .dark:
            Color(UIColor(hue: 0.454, saturation: 0.600, brightness: 0.550, alpha: 1.0))
        @unknown default:
            Color(UIColor(hue: 0.454, saturation: 0.710, brightness: 0.365, alpha: 1.0))
        }
    }

    // Muted sage — a softer iteration of primary. Use for secondary labels, tags, dividers.
    static func secondary(_ scheme: ColorScheme) -> Color {
        switch scheme {
        case .light:
            Color(UIColor(hue: 0.454, saturation: 0.380, brightness: 0.580, alpha: 1.0))
        case .dark:
            Color(UIColor(hue: 0.454, saturation: 0.320, brightness: 0.720, alpha: 1.0))
        @unknown default:
            Color(UIColor(hue: 0.454, saturation: 0.380, brightness: 0.580, alpha: 1.0))
        }
    }

    // Warm amber. Use for CTAs, highlights, and "What you'll pass" accent marks.
    static func accent(_ scheme: ColorScheme) -> Color {
        switch scheme {
        case .light:
            Color(UIColor(hue: 0.085, saturation: 0.700, brightness: 0.880, alpha: 1.0))
        case .dark:
            Color(UIColor(hue: 0.085, saturation: 0.620, brightness: 0.960, alpha: 1.0))
        @unknown default:
            Color(UIColor(hue: 0.085, saturation: 0.700, brightness: 0.880, alpha: 1.0))
        }
    }

    // Card and sheet backgrounds. Off-white with a whisper of green in light; deep forest in dark.
    static func surface(_ scheme: ColorScheme) -> Color {
        switch scheme {
        case .light:
            Color(UIColor(hue: 0.454, saturation: 0.025, brightness: 0.980, alpha: 1.0))
        case .dark:
            Color(UIColor(hue: 0.454, saturation: 0.080, brightness: 0.130, alpha: 1.0))
        @unknown default:
            Color(UIColor(hue: 0.454, saturation: 0.025, brightness: 0.980, alpha: 1.0))
        }
    }

    // Text and icons on surfaces.
    static func onSurface(_ scheme: ColorScheme) -> Color {
        switch scheme {
        case .light:
            Color(UIColor(hue: 0.454, saturation: 0.090, brightness: 0.130, alpha: 1.0))
        case .dark:
            Color(UIColor(hue: 0.454, saturation: 0.040, brightness: 0.920, alpha: 1.0))
        @unknown default:
            Color(UIColor(hue: 0.454, saturation: 0.090, brightness: 0.130, alpha: 1.0))
        }
    }
}

private struct BrandColorsPreview: View {
    @Environment(\.colorScheme) var scheme

    private let roles: [(String, (ColorScheme) -> Color)] = [
        ("primary",   BrandColors.primary),
        ("secondary", BrandColors.secondary),
        ("accent",    BrandColors.accent),
        ("surface",   BrandColors.surface),
        ("onSurface", BrandColors.onSurface),
    ]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(roles, id: \.0) { name, color in
                ZStack {
                    color(scheme)
                    Text(name)
                        .font(.caption2.monospaced())
                        .foregroundStyle(
                            name == "surface"
                                ? BrandColors.onSurface(scheme)
                                : BrandColors.surface(scheme)
                        )
                }
                .frame(maxWidth: .infinity)
                .frame(height: 56)
            }
        }
        .frame(width: 200)
    }
}

#Preview("Brand Colors — Light") {
    BrandColorsPreview()
        .preferredColorScheme(.light)
}

#Preview("Brand Colors — Dark") {
    BrandColorsPreview()
        .preferredColorScheme(.dark)
}
