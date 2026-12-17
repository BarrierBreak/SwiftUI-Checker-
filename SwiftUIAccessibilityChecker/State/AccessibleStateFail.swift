//import SwiftUI
//import UIKit
//
///// Worst-case tier: every gap from Partial remains, and several controls
///// now report state that is actively WRONG rather than merely absent —
///// permanently inverted values, a selected trait pinned to the wrong item,
///// an enabled-sounding button that does nothing, and a busy state that
///// announces completion the moment work starts. Wrong state is worse than
///// missing state: missing state makes a user look harder, wrong state
///// makes them stop looking. Deliberately broken; reference only.
//struct AccessibleStateFail: View {
//
//    @State private var selectedFilter = "Unread"
//    @State private var isDetailsExpanded = false
//    @State private var agreedToTerms = false
//    @State private var isSubmitting = false
//    @State private var email = ""
//    @State private var emailError: String?
//    @State private var isPlaying = false
//    @State private var currentStep = 2
//
//    private let filters = ["All", "Unread", "Flagged"]
//    private let steps = ["Cart", "Shipping", "Payment", "Review"]
//
//    var body: some View {
//        NavigationStack {
//            Form {
//
//                // MARK: Selected state — pinned to the wrong chip
//                Section {
//                    HStack {
//                        ForEach(filters, id: \.self) { filter in
//                            let isSelected = selectedFilter == filter
//                            Text(filter)
//                                .padding(.vertical, 6)
//                                .padding(.horizontal, 12)
//                                .background(isSelected ? Color.accentColor.opacity(0.2) : Color(.systemGray6))
//                                .clipShape(Capsule())
//                                .onTapGesture { selectedFilter = filter }
//                                // Actively wrong: the first chip is always
//                                // marked selected regardless of the real
//                                // selection, so VoiceOver and the screen
//                                // disagree about which filter is active.
//                                .accessibilityAddTraits(
//                                    filter == filters.first ? [.isButton, .isSelected] : .isButton
//                                )
//                                .srcLine()
//                            // FIX — derive from the actual state:
//                            // .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
//                        }
//                    }
//                }
//
//                // MARK: Expanded / collapsed — hidden from VoiceOver entirely
//                Section {
//                    VStack(alignment: .leading) {
//                        HStack {
//                            Text("Shipping details")
//                            Spacer()
//                            Image(systemName: "chevron.right")
//                                .rotationEffect(.degrees(isDetailsExpanded ? 90 : 0))
//                        }
//                        .contentShape(Rectangle())
//                        .onTapGesture { isDetailsExpanded.toggle() }
//                        // Actively wrong: the whole control is removed from
//                        // the accessibility tree, so the collapsed content
//                        // below it can never be revealed by a VoiceOver user.
//                        .accessibilityHidden(true)
//                        .srcLine()
//                        // FIX — expose it as a button and report its state:
//                        // .accessibilityElement(children: .combine)
//                        // .accessibilityAddTraits(.isButton)
//                        // .accessibilityValue(isDetailsExpanded ? "Expanded" : "Collapsed")
//
//                        if isDetailsExpanded {
//                            Text("Delivered in 5–7 business days.")
//                                .font(.footnote)
//                        }
//                    }
//                }
//
//                // MARK: Checked state — permanently inverted
//                Section {
//                    HStack {
//                        Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
//                        Text("I agree to the Terms of Service")
//                    }
//                    .onTapGesture { agreedToTerms.toggle() }
//                    .accessibilityElement(children: .combine)
//                    .accessibilityAddTraits(.isButton)
//                    // Actively wrong: the ternary is backwards. A user who
//                    // has NOT agreed is told they have — a consent checkbox
//                    // lying about consent.
//                    .accessibilityValue(agreedToTerms ? "Not checked" : "Checked")
//                    .srcLine()
//                    // FIX — .accessibilityValue(agreedToTerms ? "Checked" : "Not checked")
//                }
//
//                // MARK: Disabled state — inert but announced as available
//                Section {
//                    Button {
//                        // Guarded internally; nothing happens, silently.
//                    } label: {
//                        Text("Continue")
//                    }
//                    .srcLine()
//                    // Actively wrong: the button is dead code for most of the
//                    // form's life, yet reports as a normal enabled control.
//                    // No dimmed trait, no hint, no feedback on activation.
//                    // FIX — .disabled(!isFormValid) plus a hint explaining
//                    // what would enable it.
//                }
//
//                // MARK: Busy state — announces the opposite of what happened
//                Section {
//                    Button {
//                        isSubmitting = true
//                        // Actively wrong: fired at the START of the work, so
//                        // the user is told it finished while it's still in
//                        // flight — and gets nothing when it actually does.
//                        UIAccessibility.post(notification: .announcement, argument: "Submitted successfully")
//
//                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//                            isSubmitting = false
//                        }
//                    } label: {
//                        ProgressView()
//                    }
//                    .srcLine()
//                    // Icon-only trigger with no label either — reads as a
//                    // bare "progress indicator" with no action attached.
//                    // FIX — announce "Submitting" on entry and the result on
//                    // completion, and label the button.
//                }
//
//                // MARK: Invalid state — error suppressed
//                Section {
//                    TextField("", text: $email)
//                        .onChange(of: email) { _, newValue in
//                            emailError = newValue.contains("@") || newValue.isEmpty
//                                ? nil
//                                : "Enter a valid email address"
//                        }
//                        // Actively wrong: the field is unlabeled, the error
//                        // text is never rendered at all, and the value is
//                        // overwritten with a placeholder that erases both the
//                        // entered text and the error.
//                        .accessibilityValue("Empty")
//                        .srcLine()
//                    // FIX — label the field (including "required"), and put
//                    // the error into the value so it re-reads on refocus:
//                    // .accessibilityLabel("Email address, required")
//                    // .accessibilityValue(emailError ?? email)
//                }
//
//                // MARK: Play / pause — static label, no state at all
//                Section {
//                    Button {
//                        isPlaying.toggle()
//                    } label: {
//                        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
//                    }
//                    // Actively wrong: a fixed label that stops being true the
//                    // instant playback starts, and no value to correct it.
//                    .accessibilityLabel("Play")
//                    .srcLine()
//                    // FIX — flip the label with the action and carry the
//                    // state in a value:
//                    // .accessibilityLabel(isPlaying ? "Pause" : "Play")
//                    // .accessibilityValue(isPlaying ? "Playing" : "Paused")
//                }
//
//                // MARK: Current step — every step marked current
//                Section {
//                    HStack {
//                        ForEach(steps.indices, id: \.self) { index in
//                            let isCurrent = index == currentStep
//                            Text(steps[index])
//                                .font(.caption)
//                                .fontWeight(isCurrent ? .bold : .regular)
//                                .frame(maxWidth: .infinity)
//                                .onTapGesture { currentStep = index }
//                                // Actively wrong: all four steps claim to be
//                                // selected, which is indistinguishable from
//                                // none of them being selected — except it
//                                // also suggests a multi-select control.
//                                .accessibilityAddTraits([.isButton, .isSelected])
//                                .srcLine()
//                            // FIX — .accessibilityAddTraits(isCurrent ? [.isButton, .isSelected] : .isButton)
//                            // .accessibilityValue("Step \(index + 1) of \(steps.count)")
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    AccessibleStateFail()
//}



import SwiftUI

/// STATE — Fail tier
/// "Disabled state of button not defined"
/// (WCAG 2.1 SC 4.1.2 Name, Role, Value, Level A).
///
/// Part A (cases 1-2): buttons that LOOK disabled but are not disabled.
/// Part B (cases 3-6): buttons that ARE disabled with `.disabled(...)`, but
/// the state is not provided to the user: the custom style ignores the
/// disabled state so they look fully active, or the accessibility element is
/// rebuilt so the system's "dimmed" state is not exposed.
///
/// Elements covered (6) — all are defects:
///   1. Looks disabled (faded), does nothing, no .disabled
///   2. Working button faded like a disabled one, no .disabled
///   3. .disabled(true) + custom style that ignores isEnabled (looks active)
///   4. Icon-only .disabled(true) + same style (looks active)
///   5. .disabled(true) + .accessibilityElement(children: .ignore) rebuilt
///      with a label and button trait (state not exposed)
///   6. .disabled(!formComplete), always true here, + same style
///
/// Cases 1 and 2 are dimmed with `.opacity(formComplete ? 1 : 0.4)` — the source linter
/// only reports "Disabled state of button not defined" for a button dimmed on a flag (or
/// guarding its action on one) with no `.disabled(...)`; a constant opacity is not detected.
/// Expect 2 findings from Part A. Part B (cases 3-6) is not flagged by that rule.
///
/// Whether VoiceOver still says "dimmed" for cases 3-6 depends on the iOS
/// version; the fixture shows the pattern a static checker looks for: a
/// disabled button with no visual or accessible indication of that state.
///
/// Assumes the project provides `.srcLine()`.

/// Fixed colours: ignores `isEnabled`, so a disabled button looks active.
private struct IgnoresDisabledStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .foregroundStyle(.white)
            .background(Color.blue)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}

struct AccessibleStateFail: View {
    @State private var count = 0
    @State private var formComplete = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // 1. Looks disabled (faded), does nothing, state not defined.
                    Button("Save changes") {}
                        .buttonStyle(.borderedProminent)
                        .opacity(formComplete ? 1 : 0.4)
                        .srcLine()
                    
                    // 2. Works but is faded like a disabled button.
                    Button("Add item (\(count))") {
                        count += 1
                    }
                    .buttonStyle(.borderedProminent)
                    .opacity(formComplete ? 1 : 0.4)
                    .srcLine()
                    
                    
                    // 3. Text button: turns gray until the form is complete, never disabled.
                    Button("Submit") {}
                        .buttonStyle(.borderedProminent)
                        .tint(formComplete ? Color.blue : Color.gray)
                        .srcLine()
                    
                    // 4. Icon-only: the icon turns gray, the button is never disabled.
                    Button {
                    } label: {
                        Image(systemName: "trash")
                            .font(.title2)
                            .foregroundStyle(formComplete ? Color.red : Color.gray)
                    }
                    .accessibilityLabel("Delete")
                    .srcLine()
                    
                    // 5. Touches are blocked, and the element is rebuilt with a label and
                    //    button trait, so nothing tells VoiceOver it is unavailable.
                    Button("Continue") {}
                        .buttonStyle(.borderedProminent)
                        .allowsHitTesting(formComplete)
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("Continue")
                        .accessibilityAddTraits(.isButton)
                        .srcLine()
                    
                    // 6. Greyed out until the form is complete, never disabled.
                    Button("Place order") {}
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(formComplete ? Color.blue : Color.gray)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .srcLine()
                }
                .padding(24)
            }
            .background(Color.white)
            .navigationTitle("StateFail")
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    AccessibleStateFail()
}
