import SwiftUI
import UIKit

/// BUTTON ACCESSIBLE NAME — Fail tier (SwiftUI).
///
/// WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A), SC 1.1.1 Non-text Content (Level A)
/// and SC 2.5.3 Label in Name (Level A).
///
/// Rule: every button needs an accessible name that says what it does. A missing,
/// empty, blank, generic, ID or file-name label fails; a name only in the hint
/// fails; and when the button shows text, its name must contain it.
///
/// Icons are drawn in code (not SF Symbols), because iOS can guess a name for
/// some SF Symbols, which would hide the failure.
/// Every button works: tapping it shows a short toast.
///
/// Elements covered (18):
///   NAME-FAIL-01  Icon-only button (drawn image), no label                   → Fail (no name)
///   NAME-FAIL-02  Button("") — empty title                                   → Fail (no name)
///   NAME-FAIL-03  Button("   ") — spaces only                                → Fail (blank name)
///   NAME-FAIL-04  Button("Pay") + .accessibilityLabel("")                    → Fail (name wiped out)
///   NAME-FAIL-05  Icon-only, label "Button"                                  → Fail (generic name)
///   NAME-FAIL-06  Icon-only, label "btn_submit"                              → Fail (developer ID)
///   NAME-FAIL-07  Icon-only, label "ic_cart_24.png"                          → Fail (file name)
///   NAME-FAIL-08  Button("›") — symbol only                                  → Fail (symbol, not a name)
///   NAME-FAIL-09  Visible "Next", label "Continue to payment"                → Fail (label doesn't contain visible text)
///   NAME-FAIL-10  Custom view: .onTapGesture + .isButton, icon only, no label → Fail (no name)
///   NAME-FAIL-11  Tappable circle exposed with .accessibilityElement(),
///                 no label and no text                                       → Fail (no name)
///   NAME-FAIL-12  Label .iconOnly with an EMPTY title                        → Fail (no name)
///   NAME-FAIL-13  Toolbar icon button, no label (top bar)                    → Fail (no name)
///   NAME-CTRL-14  Button("Save")                                             → no row
///
///   Name put in the HINT instead of the label:
///   NAME-FAIL-15  Icon-only, .accessibilityHint("Search"), no label           → Fail (name in hint)
///   NAME-FAIL-16  Custom view, hint "Gift wrap", no label                     → Fail (name in hint)
///   NAME-FAIL-17  Label .iconOnly with empty title + hint "Share"             → Fail (name in hint)
///   NAME-FAIL-18  Icon-only, label "Button", real name in hint "Delete item"  → Fail (name in hint)
struct AccessibleButtonFail: View {
    @State private var toast: String?
    @State private var selections: [String: Int] = [:]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Group {
                        c01
                        c02
                        c03
                        c04
                        c05
                        c06
                        c07
                        c08
                        c09
                        c10
                    }
                    Group {
                        c11
                        c12
                        c13
                        c14
                        c15
                        c16
                        c17
                        c18
                    }
                }
                .padding(16)
            }
            .navigationTitle("NameFail")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showToast("Filters opened") } label: { Drawn.icon(.rows) }
                        .accessibilityIdentifier("NAME-FAIL-13")
                        .srcLine()
                }
            }
        }
        .overlay(alignment: .bottom) { toastView }
    }

    // MARK: - Cases

    private var c01: some View {
        row("01 Icon only, no label") {
            Button { showToast("Search opened") } label: { Drawn.icon(.magnifier) }
                .accessibilityIdentifier("NAME-FAIL-01")
                .srcLine()
        }
    }

    private var c02: some View {
        row("02 Empty title") {
            Button("") { showToast("Submitted") }
                .buttonStyle(.borderedProminent)
                .frame(width: 120)
                .accessibilityIdentifier("NAME-FAIL-02")
                .srcLine()
        }
    }

    private var c03: some View {
        row("03 Title of spaces only") {
            Button("   ") { showToast("Saved") }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("NAME-FAIL-03")
                .srcLine()
        }
    }

    private var c04: some View {
        row("04 Title wiped by empty label") {
            Button("Pay") { showToast("Payment started") }
                .buttonStyle(.borderedProminent)
                .accessibilityLabel("")
                .accessibilityIdentifier("NAME-FAIL-04")
                .srcLine()
        }
    }

    private var c05: some View {
        row("05 Generic label \"Button\"") {
            Button { showToast("Added to favourites") } label: { Drawn.icon(.heart) }
                .accessibilityLabel("Button")
                .accessibilityIdentifier("NAME-FAIL-05")
                .srcLine()
        }
    }

    private var c06: some View {
        row("06 Developer ID \"btn_submit\"") {
            Button { showToast("Form submitted") } label: { Drawn.icon(.arrow) }
                .accessibilityLabel("btn_submit")
                .accessibilityIdentifier("NAME-FAIL-06")
                .srcLine()
        }
    }

    private var c07: some View {
        row("07 File name \"ic_cart_24.png\"") {
            Button { showToast("Cart opened") } label: { Drawn.icon(.cart) }
                .accessibilityLabel("ic_cart_24.png")
                .accessibilityIdentifier("NAME-FAIL-07")
                .srcLine()
        }
    }

    private var c08: some View {
        row("08 Symbol \"›\" as title") {
            Button("›") { showToast("Next page") }
                .buttonStyle(.bordered)
                .accessibilityIdentifier("NAME-FAIL-08")
                .srcLine()
        }
    }

    private var c09: some View {
        row("09 Visible \"Next\", label does not match") {
            Button("Next") { showToast("Going to payment") }
                .buttonStyle(.borderedProminent)
                .accessibilityLabel("Continue to payment")
                .accessibilityIdentifier("NAME-FAIL-09")
                .srcLine()
        }
    }

    private var c10: some View {
        row("10 Custom view, no label") {
            Drawn.icon(.gift)
                .frame(width: 44, height: 44)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 8))
                .onTapGesture { showToast("Gift wrap added") }
                .accessibilityElement()
                .accessibilityAddTraits(.isButton)
                .accessibilityAction { showToast("Gift wrap added") }
                .accessibilityIdentifier("NAME-FAIL-10")
                .srcLine()
        }
    }

    private var c11: some View {
        row("11 Tappable circle, no label or text") {
            Circle()
                .fill(Color.blue)
                .frame(width: 44, height: 44)
                .onTapGesture { showToast("Chat opened") }
                .accessibilityElement()
                .accessibilityAction { showToast("Chat opened") }
                .accessibilityIdentifier("NAME-FAIL-11")
                .srcLine()
        }
    }

    private var c12: some View {
        row("12 Label .iconOnly with empty title") {
            Button { showToast("Bookmarked") } label: {
                Label { Text("") } icon: { Drawn.icon(.rows) }
                    .labelStyle(.iconOnly)
            }
            .accessibilityIdentifier("NAME-FAIL-12")
                .srcLine()
        }
    }

    private var c13: some View {
        row("13 Toolbar icon, no label (top bar)") {
            Text("See the navigation bar")
                .font(.footnote)
                .accessibilityHidden(true)
                .srcLine()
        }
    }

    private var c14: some View {
        row("14 Control") {
            Button("Save") { showToast("Saved") }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("NAME-CTRL-14")
                .srcLine()
        }
    }

    private var c15: some View {
        row("15 Icon: name in hint, no label") {
            Button { showToast("Search opened") } label: { Drawn.icon(.magnifier) }
                .accessibilityHint("Search")
                .accessibilityIdentifier("NAME-FAIL-15")
                .srcLine()
        }
    }

    private var c16: some View {
        row("16 Custom view: name in hint, no label") {
            Drawn.icon(.gift)
                .frame(width: 44, height: 44)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 8))
                .onTapGesture { showToast("Gift wrap added") }
                .accessibilityElement()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Gift wrap")
                .accessibilityAction { showToast("Gift wrap added") }
                .accessibilityIdentifier("NAME-FAIL-16")
                .srcLine()
        }
    }

    private var c17: some View {
        row("17 Empty-title Label + hint only") {
            Button { showToast("Share sheet opened") } label: {
                Label { Text("") } icon: { Drawn.icon(.share) }
                    .labelStyle(.iconOnly)
            }
            .accessibilityHint("Share")
            .accessibilityIdentifier("NAME-FAIL-17")
                .srcLine()
        }
    }

    private var c18: some View {
        row("18 Label \"Button\", real name in hint") {
            Button { showToast("Item deleted") } label: { Drawn.icon(.arrow) }
                .accessibilityLabel("Button")
                .accessibilityHint("Delete item")
                .accessibilityIdentifier("NAME-FAIL-18")
                .srcLine()
        }
    }

    // MARK: - Layout

    /// One case: a small caption (for humans only) above the control.
    private func row<Content: View>(_ caption: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(caption)
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Segmented picker helpers

    /// A segmented Picker. Shows a toast when the selection changes.
    private func picker<Content: View>(_ id: String, title: String = "",
                                       @ViewBuilder content: () -> Content) -> some View {
        Picker(title, selection: selection(id)) { content() }
            .pickerStyle(.segmented)
            .accessibilityIdentifier(id)
    }

    private func selection(_ id: String) -> Binding<Int> {
        Binding(
            get: { selections[id, default: 0] },
            set: { selections[id] = $0; showToast("Option \($0 + 1) selected") }
        )
    }

    // MARK: - Toast

    private func showToast(_ message: String) {
        toast = message
        UIAccessibility.post(notification: .announcement, argument: message)
        let current = message
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(2))
            if toast == current { toast = nil }
        }
    }

    private var toastView: some View {
        Group {
            if let toast {
                Text(toast)
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.black.opacity(0.85), in: RoundedRectangle(cornerRadius: 10))
                    .padding(.bottom, 16)
                    .accessibilityIdentifier("toast")
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: toast)
    }
}

// MARK: - Drawn icons and swatches (no names guessed by iOS)

private enum Drawn {
    enum Kind { case magnifier, heart, arrow, cart, gift, share, list, grid, map, rows }

    /// A 24×24 icon drawn in code, as a template image.
    static func icon(_ kind: Kind) -> Image {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 24, height: 24))
        let ui = renderer.image { context in
            let ctx = context.cgContext
            UIColor.black.setStroke(); UIColor.black.setFill()
            ctx.setLineWidth(2); ctx.setLineCap(.round); ctx.setLineJoin(.round)
            switch kind {
            case .magnifier:
                ctx.strokeEllipse(in: CGRect(x: 3, y: 3, width: 12, height: 12))
                ctx.move(to: CGPoint(x: 13.5, y: 13.5)); ctx.addLine(to: CGPoint(x: 20, y: 20)); ctx.strokePath()
            case .heart:
                let p = UIBezierPath()
                p.move(to: CGPoint(x: 12, y: 20))
                p.addCurve(to: CGPoint(x: 12, y: 7), controlPoint1: CGPoint(x: 0, y: 12), controlPoint2: CGPoint(x: 6, y: 0))
                p.addCurve(to: CGPoint(x: 12, y: 20), controlPoint1: CGPoint(x: 18, y: 0), controlPoint2: CGPoint(x: 24, y: 12))
                ctx.addPath(p.cgPath); ctx.fillPath()
            case .arrow:
                ctx.move(to: CGPoint(x: 4, y: 12)); ctx.addLine(to: CGPoint(x: 20, y: 12))
                ctx.move(to: CGPoint(x: 14, y: 6)); ctx.addLine(to: CGPoint(x: 20, y: 12)); ctx.addLine(to: CGPoint(x: 14, y: 18))
                ctx.strokePath()
            case .cart:
                ctx.move(to: CGPoint(x: 2, y: 4)); ctx.addLine(to: CGPoint(x: 6, y: 4))
                ctx.addLine(to: CGPoint(x: 8, y: 15)); ctx.addLine(to: CGPoint(x: 19, y: 15)); ctx.addLine(to: CGPoint(x: 21, y: 7))
                ctx.addLine(to: CGPoint(x: 7, y: 7)); ctx.strokePath()
                ctx.fillEllipse(in: CGRect(x: 8, y: 18, width: 3, height: 3))
                ctx.fillEllipse(in: CGRect(x: 16, y: 18, width: 3, height: 3))
            case .gift:
                ctx.stroke(CGRect(x: 4, y: 9, width: 16, height: 11))
                ctx.stroke(CGRect(x: 3, y: 6, width: 18, height: 3))
                ctx.move(to: CGPoint(x: 12, y: 6)); ctx.addLine(to: CGPoint(x: 12, y: 20)); ctx.strokePath()
            case .share:
                ctx.move(to: CGPoint(x: 12, y: 3)); ctx.addLine(to: CGPoint(x: 12, y: 15))
                ctx.move(to: CGPoint(x: 8, y: 7)); ctx.addLine(to: CGPoint(x: 12, y: 3)); ctx.addLine(to: CGPoint(x: 16, y: 7))
                ctx.move(to: CGPoint(x: 6, y: 11)); ctx.addLine(to: CGPoint(x: 4, y: 11)); ctx.addLine(to: CGPoint(x: 4, y: 21))
                ctx.addLine(to: CGPoint(x: 20, y: 21)); ctx.addLine(to: CGPoint(x: 20, y: 11)); ctx.addLine(to: CGPoint(x: 18, y: 11))
                ctx.strokePath()
            case .list:
                for y in [6.0, 12.0, 18.0] {
                    ctx.fillEllipse(in: CGRect(x: 3, y: y - 1.5, width: 3, height: 3))
                    ctx.move(to: CGPoint(x: 9, y: y)); ctx.addLine(to: CGPoint(x: 21, y: y))
                }
                ctx.strokePath()
            case .grid:
                for (x, y) in [(3.0, 3.0), (13.0, 3.0), (3.0, 13.0), (13.0, 13.0)] {
                    ctx.stroke(CGRect(x: x, y: y, width: 8, height: 8))
                }
            case .map:
                ctx.move(to: CGPoint(x: 3, y: 6)); ctx.addLine(to: CGPoint(x: 9, y: 3)); ctx.addLine(to: CGPoint(x: 15, y: 6))
                ctx.addLine(to: CGPoint(x: 21, y: 3)); ctx.addLine(to: CGPoint(x: 21, y: 18)); ctx.addLine(to: CGPoint(x: 15, y: 21))
                ctx.addLine(to: CGPoint(x: 9, y: 18)); ctx.addLine(to: CGPoint(x: 3, y: 21)); ctx.closePath()
                ctx.strokePath()
            case .rows:
                for y in [4.0, 10.0, 16.0] { ctx.stroke(CGRect(x: 3, y: y, width: 18, height: 4)) }
            }
        }
        return Image(uiImage: ui).renderingMode(.template)
    }

    /// A small filled colour circle, drawn in its own colour (a "photo"-style image).
    static func swatch(_ color: UIColor) -> Image {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 18, height: 18))
        let ui = renderer.image { _ in
            color.setFill()
            UIBezierPath(ovalIn: CGRect(x: 1, y: 1, width: 16, height: 16)).fill()
        }
        return Image(uiImage: ui).renderingMode(.original)
    }
}


#Preview {
    AccessibleButtonFail()
}
