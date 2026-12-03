import UIKit

/// Posts VoiceOver announcements. Kept out of the screen files so each screen's status lines
/// are judged on their own wording and traits.
enum LiveRegionAnnouncer {
    /// Posts a VoiceOver announcement after a short delay.
    /// The delay lets VoiceOver finish speaking the button's own feedback,
    /// otherwise the announcement is interrupted and never spoken.
    static func announce(_ message: String) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            UIAccessibility.post(notification: .announcement, argument: message)
        }
    }
}
