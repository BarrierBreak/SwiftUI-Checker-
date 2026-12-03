//import SwiftUI
//
///// LIVE REGION — Fail tier.
/////
///// Elements covered (3):
/////   1. "Upload failed"    — no live-region trait  → BB40103 Fail (family liveRegion)
/////   2. "Changes saved"    — no live-region trait  → BB40103 Fail
/////   3. "Account overview" — ordinary text         → no row (not a status message)
//struct AccessibleLiveRegionFail: View {
//    var body: some View {
//        NavigationStack {
//            ScrollView {
//                VStack(alignment: .leading, spacing: 24) {
//                    Text("Account overview")
//                        .font(.headline)
//
//                    Text("Upload failed")
//                        .srcLine()
//
//                    Text("Changes saved")
//                        .srcLine()
//                }
//                .padding(24)
//            }
//            .navigationTitle("LiveRegionFail")
//        }
//    }
//}
//
//#Preview {
//    AccessibleLiveRegionFail()
//}

import SwiftUI
/// LIVE REGION — Fail tier.
///
/// Elements covered (4):
///   1. "Upload failed"       — .updatesFrequently trait        → BB40104 Pass (live region)
///   2. "Changes saved"       — no live-region trait            → BB40103 Fail
///   3. "Last updated: never" — no live-region trait, silent    → BB40103 Fail
///   4. "Account overview"    — ordinary text                   → no row (not a status message)
///
/// Dynamic content (2):
///   A. "Upload status" text — ANNOUNCED: posts a VoiceOver announcement whenever it updates,
///                             and stays visible on screen for a few seconds. The post lives in
///                             LiveRegionAnnouncer.swift, so this file holds no announcement and
///                             the status lines below are judged on their own.
///   B. "Last updated" text  — NOT announced: updates visually only, no announcement is posted.
struct AccessibleLiveRegionFail: View {
    /// How long the upload status message stays on screen.
    private let statusVisibleDuration: Duration = .seconds(5)
 
    /// Dynamic content A: updated (and announced) when the upload is retried.
    @State private var uploadStatus = "Upload idle"
    @State private var isStatusActive = false
    @State private var retryCount = 0
    @State private var resetTask: Task<Void, Never>?
 
    /// Dynamic content B: updated silently when changes are synced.
    @State private var lastUpdated = "Last updated: never"
    @State private var syncCount = 0
 
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text("Account overview")
                        .font(.headline)
 
                    // Live region — carries the trait, so VoiceOver speaks it when it changes.
                    Text("Upload failed")
                        .accessibilityAddTraits(.updatesFrequently)
                        .srcLine()

                    // Status message with no live-region trait.
                    Text("Changes saved")
                        .srcLine()

                    // Dynamic content A — ANNOUNCED on update, visible for a while.
                    Text(uploadStatus)
                        .font(.subheadline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(isStatusActive ? Color.accentColor.opacity(0.15) : Color.clear)
                        )
                        .animation(.easeInOut(duration: 0.25), value: isStatusActive)
                        .accessibilityIdentifier("uploadStatus")
                        .srcLine()

                    // Dynamic content B — NOT announced on update.
                    Text(lastUpdated)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("lastUpdated")
                        .srcLine()

                    Button("Retry upload") {
                        retryCount += 1
                        let message = "Upload retry \(retryCount) in progress"
                        showStatus(message)
                        LiveRegionAnnouncer.announce(message)
                    }
                    .buttonStyle(.borderedProminent)
 
                    Button("Sync now") {
                        syncCount += 1
                        // Deliberately no announcement; the text above just re-renders.
                        lastUpdated = "Last updated: sync #\(syncCount)"
                    }
                    .buttonStyle(.bordered)
                }
                .padding(24)
            }
            .navigationTitle("LiveRegionFail")
        }
    }
 
    /// Shows the message, then reverts to idle after `statusVisibleDuration`.
    /// Any earlier pending reset is cancelled so repeated taps restart the timer.
    private func showStatus(_ message: String) {
        resetTask?.cancel()
        uploadStatus = message
        isStatusActive = true
 
        resetTask = Task { @MainActor in
            try? await Task.sleep(for: statusVisibleDuration)
            guard !Task.isCancelled else { return }
            uploadStatus = "Upload idle"
            isStatusActive = false
        }
    }
}
 
#Preview {
    AccessibleLiveRegionFail()
}
