import SwiftUI

/// Same visual chip as AccessibleKeyboardPass, but deliberately missing .focusable() — so
/// it's reachable by touch and VoiceOver (it still carries .isButton), but invisible to
/// hardware-keyboard Tab navigation.
struct KeyboardInaccessibleChip: View {
    let title: String
    @Binding var isOn: Bool

    var body: some View {
        Text(title)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(10)
            .onTapGesture { isOn.toggle() }
            .accessibilityAddTraits(.isButton)
            .accessibilityLabel(title)
            .accessibilityValue(isOn ? "On" : "Off")
            .srcLine()
    }
}

/// A real UISwitch taken out of the keyboard focus order. Setting accessibility properties
/// alone does not do that — a UISwitch is focusable by default — so the subclass overrides
/// `canBecomeFocused`. The `.button` trait makes the framework judge it as a button, so it
/// reports BB41035 "Button not operable with keyboard". (It also replaces the switch's own
/// toggle role, which the Role/Trait rules may report separately.)
final class NonFocusableSwitch: UISwitch {
    override var canBecomeFocused: Bool { false }
}

struct NonFocusableNotificationsToggle: UIViewRepresentable {
    @Binding var isOn: Bool
    /// Source line of the call site, written into the UISwitch's own identifier — the
    /// `.srcLine()` modifier does not reach the UIKit view inside a representable.
    let line: Int

    /// `#line` as an init default expands at the call site; as a property default it would
    /// be this declaration's line.
    init(isOn: Binding<Bool>, line: Int = #line) {
        _isOn = isOn
        self.line = line
    }

    func makeUIView(context: Context) -> UISwitch {
        let toggle = NonFocusableSwitch()
        toggle.isOn = isOn
        toggle.isAccessibilityElement = true
        toggle.accessibilityLabel = "Notifications"
        toggle.accessibilityTraits = .button
        toggle.accessibilityIdentifier = "src:AccessibleKeyboardFail.swift:\(line)"
        toggle.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return toggle
    }

    func updateUIView(_ uiView: UISwitch, context: Context) {
        uiView.isOn = isOn
    }

    func makeCoordinator() -> Coordinator { Coordinator(isOn: $isOn) }

    final class Coordinator: NSObject {
        var isOn: Binding<Bool>
        init(isOn: Binding<Bool>) { self.isOn = isOn }
        @objc func valueChanged(_ sender: UISwitch) { isOn.wrappedValue = sender.isOn }
    }
}

struct AccessibleKeyboardFail: View {
    @State private var favoriteOn = false
    @State private var notificationsOn = false
    @State private var switchNotificationsOn = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Custom controls — touch-only, not keyboard-focusable") {
                    KeyboardInaccessibleChip(title: "Add to favorites", isOn: $favoriteOn)
                    KeyboardInaccessibleChip(title: "Enable notifications", isOn: $notificationsOn)
                }
                Section("UIKit switch — removed from the focus order") {
                    HStack {
                        Text("Notifications")
                        Spacer()
                        NonFocusableNotificationsToggle(isOn: $switchNotificationsOn)
                            .fixedSize()
                    }
                }
            }
            .navigationTitle("Accessible Keyboard (Fail)")
        }
    }
}

#Preview {
    AccessibleKeyboardFail()
}
