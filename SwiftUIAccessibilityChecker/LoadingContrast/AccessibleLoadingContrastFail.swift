import SwiftUI

/// LOADING CONTRAST — Fail tier (WCAG 2.1 SC 1.4.11 Non-text Contrast, applied to loading indicators).
///
/// Every case below uses NO visible text, so the indicator is the only sign of loading, and
/// every case keeps an accessibility label, so only contrast fails. No `.srcLine()` is needed:
/// each finding is reported on the indicator's own line.
///
/// Cases (8) — all are defects, BB40064 Fail:
///   LOAD-CONTRAST-FAIL-01  Spinner (ProgressView)                  #D3D3D3 on #FFFFFF   1.50 : 1
///   LOAD-CONTRAST-FAIL-02  Progress bar with track                 #CCCCCC on #F0F0F0   1.41 : 1
///   LOAD-CONTRAST-FAIL-03  Progress bar (.linear) on white         #CCCCCC on #FFFFFF   1.61 : 1
///   LOAD-CONTRAST-FAIL-04  Refresh spinner (large)                 #D3D3D3 on #FFFFFF   1.50 : 1
///   LOAD-CONTRAST-FAIL-05  Spinner inside a button                 #FFFFFF on #9DB8E8   2.01 : 1
///   LOAD-CONTRAST-FAIL-06  Circular progress ring (custom)         #CCCCCC on #F0F0F0   1.41 : 1 (ring vs track)
///   LOAD-CONTRAST-FAIL-07  Animated dots (custom)                  #D9D9D9 on #FFFFFF   1.41 : 1
///   LOAD-CONTRAST-FAIL-08  Skeleton placeholders (custom)          #EBEBEB on #FFFFFF   1.19 : 1
struct AccessibleLoadingContrastFail: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // LOAD-CONTRAST-FAIL-01
                    ProgressView()
                        .tint(Color(hex: "#D3D3D3"))
                        .accessibilityLabel("Loading")

                    // LOAD-CONTRAST-FAIL-02
                    ProgressView(value: 0.6)
                        .tint(Color(hex: "#CCCCCC"))
                        .background(Color(hex: "#F0F0F0"))
                        .accessibilityLabel("Upload progress")

                    // LOAD-CONTRAST-FAIL-03
                    ProgressView(value: 0.4)
                        .progressViewStyle(.linear)
                        .tint(Color(hex: "#CCCCCC"))
                        .accessibilityLabel("Download progress")

                    // LOAD-CONTRAST-FAIL-04
                    ProgressView()
                        .controlSize(.large)
                        .tint(Color(hex: "#D3D3D3"))
                        .accessibilityLabel("Refreshing")

                    // LOAD-CONTRAST-FAIL-05
                    Button(action: {}) {
                        ProgressView()
                            .tint(Color(hex: "#FFFFFF"))
                            .accessibilityLabel("Submitting")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Color(hex: "#9DB8E8"))

                    // LOAD-CONTRAST-FAIL-06
                    ZStack {
                        Circle()
                            .stroke(Color(hex: "#F0F0F0"), lineWidth: 8)
                        Circle()
                            .trim(from: 0, to: 0.6)
                            .stroke(Color(hex: "#CCCCCC"), lineWidth: 8)
                            .rotationEffect(.degrees(-90))
                    }
                    .frame(width: 60, height: 60)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Loading, 60 percent")
                    .accessibilityAddTraits(.updatesFrequently)

                    // LOAD-CONTRAST-FAIL-07
                    HStack(spacing: 8) {
                        Circle()
                            .fill(Color(hex: "#D9D9D9"))
                            .frame(width: 12, height: 12)
                        Circle()
                            .fill(Color(hex: "#D9D9D9"))
                            .frame(width: 12, height: 12)
                        Circle()
                            .fill(Color(hex: "#D9D9D9"))
                            .frame(width: 12, height: 12)
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Loading")
                    .accessibilityAddTraits(.updatesFrequently)

                    // LOAD-CONTRAST-FAIL-08
                    VStack(alignment: .leading, spacing: 8) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(hex: "#EBEBEB"))
                            .frame(height: 16)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(hex: "#EBEBEB"))
                            .frame(width: 200, height: 16)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(hex: "#EBEBEB"))
                            .frame(width: 140, height: 16)
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Loading content")
                }
                .padding(24)
                .background(Color(hex: "#FFFFFF"))
            }
            .navigationTitle("LoadingContrastFail")
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    AccessibleLoadingContrastFail()
}
