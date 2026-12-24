import SwiftUI
import UIKit

/// AccessibleTabControlFail — FAIL fixtures for tab and segmented control accessible names (SwiftUI).
///
///   BB40037  Verify if accessible name specified for segmented control is descriptive (Validate)
///   BB40038  Missing accessible name for segmented control
///   BB40039  Missing accessible name for image segmented control
/// WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and SC 1.1.1 Non-text Content (Level A).
///
/// Every case here is a failure: no segment or tab has a valid name.
///
/// Kinds of tab covered: segmented Picker (text, icons, swatches, Label, ForEach, emoji),
/// palette Picker, a segmented Picker in the navigation bar, TabView with .tabItem, TabView
/// with the iOS 18 Tab API, custom tab strips, scrolling chip tabs, a custom bottom tab bar,
/// a custom strip exposed as a Picker, and UIKit UISegmentedControl / UITabBar in SwiftUI.
///
/// Layout: every case is on this ONE scrolling screen, so a single scan sees all of them.
/// Each case is a small caption (hidden from assistive technology) above its control, and
/// the control's accessibilityIdentifier is the case ID. TabViews sit inline at a fixed
/// height. The navigation-bar case is in the toolbar at the top of the screen.
/// Choosing a segment or tab shows a short toast ("toast") that VoiceOver also announces.
/// Icons are drawn in code so iOS cannot guess a name (except where SF Symbols are the point).
///
/// Cases:
///   SEG-FAIL-01  Picker: empty titles                                → BB40038
///   SEG-FAIL-02  Picker: titles of spaces only                       → BB40038
///   SEG-FAIL-03  Picker: visible "Day" / "Week", .accessibilityLabel("") → BB40038
///   SEG-FAIL-04  Picker: drawn icons, no labels                      → BB40039
///   SEG-FAIL-05  Picker: SF Symbol icons, no labels (iOS may guess)  → BB40039
///   SEG-FAIL-06  Picker: colour swatches, no labels                  → BB40039
///   SEG-FAIL-07  Picker: icons with .accessibilityHidden(true)       → BB40039
///   SEG-FAIL-08  Picker: names only in .accessibilityHint            → BB40039
///
///   SEG-FAIL-09  TabView: empty titles                               → BB40038
///   SEG-FAIL-10  TabView: titles of spaces only                      → BB40038
///   SEG-FAIL-11  TabView: visible titles, .accessibilityLabel("")    → BB40038
///   SEG-FAIL-12  TabView: drawn icons only, no labels                → BB40039
///   SEG-FAIL-13  TabView: SF Symbols only, no labels (iOS may guess) → BB40039
///   SEG-FAIL-14  TabView: icons only, one with .badge, no labels     → BB40039
///   SEG-FAIL-15  TabView: icons, names only in .accessibilityHint    → BB40039
///   SEG-FAIL-16  TabView: Label with an icon and an empty title      → BB40039
///
///   SEG-FAIL-17  Picker: Label items, empty titles, drawn icons      → BB40039
///   SEG-FAIL-18  Picker: built with ForEach from empty names         → BB40038
///   SEG-FAIL-19  Picker: icons with .accessibilityIdentifier only    → BB40039
///   SEG-FAIL-20  Picker: icons, names only in .accessibilityValue    → BB40039
///   SEG-FAIL-21  Palette Picker: drawn icons, no labels              → BB40039
///   SEG-FAIL-22  Segmented Picker in the navigation bar, icons only  → BB40039
///   SEG-FAIL-23  Tab API (iOS 18): empty Text labels                 → BB40038
///   SEG-FAIL-24  Tab API (iOS 18): drawn icon labels only            → BB40039
///   SEG-FAIL-25  Tab API (iOS 18): Label, empty title, one badge     → BB40039
///   SEG-FAIL-26  TabView .tabItem: icons with identifier only        → BB40039
///   SEG-FAIL-27  Custom tab strip: empty titles                      → BB40038
///   SEG-FAIL-28  Custom tab strip: drawn icons, no labels            → BB40039
///   SEG-FAIL-29  Scrolling chip tabs: drawn icons, no labels         → BB40039
///   SEG-FAIL-30  Custom bottom tab bar: drawn icons only             → BB40039
///   SEG-FAIL-31  UIKit UISegmentedControl in SwiftUI: nil titles     → BB40038
///   SEG-FAIL-32  UIKit UISegmentedControl in SwiftUI: icons only     → BB40039
///   SEG-FAIL-33  UIKit UITabBar in SwiftUI: icons only               → BB40039
///   SEG-FAIL-34  Custom strip as a Picker (.accessibilityRepresentation), empty names → BB40038
///
/// Expected: BB40038 × 11, BB40039 × 23 (34 fails, no validates).
struct AccessibleTabControlFail: View {
    @State private var toast: String?
    @State private var selections: [String: Int] = [:]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Group {
                        c01
                        c02
                        c03
                        c04
                        c05
                        c06
                        c07
                        c08
                    }
                    Group {
                        c09
                        c10
                        c11
                        c12
                        c13
                        c14
                        c15
                        c16
                    }
                    Group {
                        c17
                        c18
                        c19
                        c20
                        c21
                        c22
                        c23
                        c24
                    }
                    Group {
                        c25
                        c26
                        c27
                        c28
                        c29
                        c30
                        c31
                        c32
                    }
                    Group {
                        c33
                        c34
                    }
                }
                .padding(16)
            }
            .navigationTitle("TabControlFail")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    segmented(selection("SEG-FAIL-22")) {
                        Drawn.icon(.list).tag(0)
                        Drawn.icon(.grid).tag(1)
                    }
                    .frame(width: 200)
                    .accessibilityIdentifier("SEG-FAIL-22")
                }
            }
        }
        .overlay(alignment: .bottom) { toastView }
    }

    // MARK: - Cases

    private var c01: some View {
        row("01 Empty titles", id: "SEG-FAIL-01") {
            segmented(selection("SEG-FAIL-01")) {
                Text("").tag(0)
                Text("").tag(1)
            }
        }
    }

    private var c02: some View {
        row("02 Titles of spaces only", id: "SEG-FAIL-02") {
            segmented(selection("SEG-FAIL-02")) {
                Text("  ").tag(0)
                Text("  ").tag(1)
            }
        }
    }

    private var c03: some View {
        row("03 Visible titles, names wiped out", id: "SEG-FAIL-03") {
            segmented(selection("SEG-FAIL-03")) {
                Text("Day").accessibilityLabel("").tag(0)
                Text("Week").accessibilityLabel("").tag(1)
            }
        }
    }

    private var c04: some View {
        row("04 Drawn icons, no labels", id: "SEG-FAIL-04") {
            segmented(selection("SEG-FAIL-04")) {
                Drawn.icon(.list).tag(0)
                Drawn.icon(.grid).tag(1)
            }
        }
    }

    private var c05: some View {
        row("05 SF Symbol icons, no labels", id: "SEG-FAIL-05") {
            segmented(selection("SEG-FAIL-05")) {
                Image(systemName: "list.bullet").tag(0)
                Image(systemName: "square.grid.2x2").tag(1)
            }
        }
    }

    private var c06: some View {
        row("06 Colour swatches, no labels", id: "SEG-FAIL-06") {
            segmented(selection("SEG-FAIL-06")) {
                Drawn.swatch(.systemRed).tag(0)
                Drawn.swatch(.systemBlue).tag(1)
                Drawn.swatch(.systemGreen).tag(2)
            }
        }
    }

    private var c07: some View {
        row("07 Icons hidden from accessibility", id: "SEG-FAIL-07") {
            segmented(selection("SEG-FAIL-07")) {
                Drawn.icon(.map).accessibilityHidden(true).tag(0)
                Drawn.icon(.rows).accessibilityHidden(true).tag(1)
            }
        }
    }

    private var c08: some View {
        row("08 Icons: names only in hints", id: "SEG-FAIL-08") {
            segmented(selection("SEG-FAIL-08")) {
                Drawn.icon(.list).accessibilityHint("List view").tag(0)
                Drawn.icon(.grid).accessibilityHint("Grid view").tag(1)
            }
        }
    }

    private var c09: some View {
        row("09 Tab bar: empty titles", id: "SEG-FAIL-09") {
            tabs(selection("SEG-FAIL-09")) {
                tabScreen("Home screen")
                    .tabItem { Text("") }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Text("") }
                    .tag(1)
                tabScreen("Profile screen")
                    .tabItem { Text("") }
                    .tag(2)
            }
        }
    }

    private var c10: some View {
        row("10 Tab bar: titles of spaces only", id: "SEG-FAIL-10") {
            tabs(selection("SEG-FAIL-10")) {
                tabScreen("Home screen")
                    .tabItem { Text("  ") }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Text("  ") }
                    .tag(1)
            }
        }
    }

    private var c11: some View {
        row("11 Tab bar: titles, names wiped out", id: "SEG-FAIL-11") {
            tabs(selection("SEG-FAIL-11")) {
                tabScreen("Home screen")
                    .tabItem { Text("Home").accessibilityLabel("") }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Text("Orders").accessibilityLabel("") }
                    .tag(1)
            }
        }
    }

    private var c12: some View {
        row("12 Tab bar: drawn icons only, no labels", id: "SEG-FAIL-12") {
            tabs(selection("SEG-FAIL-12")) {
                tabScreen("Home screen")
                    .tabItem { Drawn.icon(.home) }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Drawn.icon(.bag) }
                    .tag(1)
                tabScreen("Profile screen")
                    .tabItem { Drawn.icon(.person) }
                    .tag(2)
            }
        }
    }

    private var c13: some View {
        row("13 Tab bar: SF Symbol icons only, no labels", id: "SEG-FAIL-13") {
            tabs(selection("SEG-FAIL-13")) {
                tabScreen("Home screen")
                    .tabItem { Image(systemName: "house") }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Image(systemName: "bag") }
                    .tag(1)
            }
        }
    }

    private var c14: some View {
        row("14 Tab bar: icon with badge, no label", id: "SEG-FAIL-14") {
            tabs(selection("SEG-FAIL-14")) {
                tabScreen("Home screen")
                    .tabItem { Drawn.icon(.home) }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Drawn.icon(.bag) }
                    .badge(3)
                    .tag(1)
            }
        }
    }

    private var c15: some View {
        row("15 Tab bar: icons, names only in hints", id: "SEG-FAIL-15") {
            tabs(selection("SEG-FAIL-15")) {
                tabScreen("Home screen")
                    .tabItem { Drawn.icon(.home).accessibilityHint("Home") }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Drawn.icon(.bag).accessibilityHint("Orders") }
                    .tag(1)
            }
        }
    }

    private var c16: some View {
        row("16 Tab bar: Label with empty title", id: "SEG-FAIL-16") {
            tabs(selection("SEG-FAIL-16")) {
                tabScreen("Home screen")
                    .tabItem { Label { Text("") } icon: { Drawn.icon(.home) } }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Label { Text("") } icon: { Drawn.icon(.bag) } }
                    .tag(1)
            }
        }
    }

    private var c17: some View {
        row("17 Picker: Label items, empty titles", id: "SEG-FAIL-17") {
            segmented(selection("SEG-FAIL-17")) {
                Label { Text("") } icon: { Drawn.icon(.list) }.tag(0)
                Label { Text("") } icon: { Drawn.icon(.grid) }.tag(1)
            }
        }
    }

    private var c18: some View {
        row("18 Picker: built with ForEach, empty names", id: "SEG-FAIL-18") {
            segmented(selection("SEG-FAIL-18")) {
                ForEach(Array(["", "", ""].enumerated()), id: \.offset) { index, name in
                    Text(name).tag(index)
                }
            }
        }
    }

    private var c19: some View {
        row("19 Picker: icons with an identifier only", id: "SEG-FAIL-19") {
            segmented(selection("SEG-FAIL-19")) {
                Drawn.icon(.list).accessibilityIdentifier("list-view").tag(0)
                Drawn.icon(.grid).accessibilityIdentifier("grid-view").tag(1)
            }
        }
    }

    private var c20: some View {
        row("20 Picker: icons, names only in the value", id: "SEG-FAIL-20") {
            segmented(selection("SEG-FAIL-20")) {
                Drawn.icon(.list).accessibilityValue("List view").tag(0)
                Drawn.icon(.grid).accessibilityValue("Grid view").tag(1)
            }
        }
    }

    private var c21: some View {
        row("21 Palette Picker: icons, no labels", id: "SEG-FAIL-21") {
            AnyView(Picker("", selection: selection("SEG-FAIL-21")) {
                Drawn.icon(.list).tag(0)
                Drawn.icon(.grid).tag(1)
                Drawn.icon(.map).tag(2)
            }
            .pickerStyle(.palette))
        }
    }

    private var c22: some View {
        row("22 Segmented Picker in the navigation bar: icons, no labels (in the navigation bar, at the top)", id: "SEG-FAIL-22.note") {
            Text("↑ This control is in the navigation bar.")
                .font(.footnote)
                .accessibilityHidden(true)
        }
    }

    private var c23: some View {
        row("23 Tab API (iOS 18): empty text titles", id: "SEG-FAIL-23") {
            AnyView(Group {
                if #available(iOS 18.0, *) {
                    TabView(selection: selection("SEG-FAIL-23")) {
                        Tab(value: 0) { tabScreen("Home screen") } label: { Text("") }
                        Tab(value: 1) { tabScreen("Orders screen") } label: { Text("") }
                    }
                    .inlineTabFrame()
                } else {
                    Text("This case needs iOS 18 (Tab API).").font(.footnote)
                }
            })
        }
    }

    private var c24: some View {
        row("24 Tab API (iOS 18): drawn icons only", id: "SEG-FAIL-24") {
            AnyView(Group {
                if #available(iOS 18.0, *) {
                    TabView(selection: selection("SEG-FAIL-24")) {
                        Tab(value: 0) { tabScreen("Home screen") } label: { Drawn.icon(.home) }
                        Tab(value: 1) { tabScreen("Orders screen") } label: { Drawn.icon(.bag) }
                    }
                    .inlineTabFrame()
                } else {
                    Text("This case needs iOS 18 (Tab API).").font(.footnote)
                }
            })
        }
    }

    private var c25: some View {
        row("25 Tab API (iOS 18): Label with empty title + badge", id: "SEG-FAIL-25") {
            AnyView(Group {
                if #available(iOS 18.0, *) {
                    TabView(selection: selection("SEG-FAIL-25")) {
                        Tab(value: 0) { tabScreen("Home screen") } label: { Label { Text("") } icon: { Drawn.icon(.home) } }
                        Tab(value: 1) { tabScreen("Orders screen") } label: { Label { Text("") } icon: { Drawn.icon(.bag) } }
                            .badge(2)
                    }
                    .inlineTabFrame()
                } else {
                    Text("This case needs iOS 18 (Tab API).").font(.footnote)
                }
            })
        }
    }

    private var c26: some View {
        row("26 TabView .tabItem: identifier only", id: "SEG-FAIL-26") {
            tabs(selection("SEG-FAIL-26")) {
                tabScreen("Home screen")
                    .tabItem { Drawn.icon(.home).accessibilityIdentifier("home-tab") }
                    .tag(0)
                tabScreen("Orders screen")
                    .tabItem { Drawn.icon(.bag).accessibilityIdentifier("orders-tab") }
                    .tag(1)
            }
        }
    }

    private var c27: some View {
        row("27 Custom tab strip: empty titles", id: "SEG-FAIL-27") {
            AnyView(CustomTabStrip(selection: selection("SEG-FAIL-27"), items: [
                AnyView(Text("")),
                AnyView(Text("")),
                AnyView(Text(""))
            ]))
        }
    }

    private var c28: some View {
        row("28 Custom tab strip: drawn icons, no labels", id: "SEG-FAIL-28") {
            AnyView(CustomTabStrip(selection: selection("SEG-FAIL-28"), items: [
                AnyView(Drawn.icon(.list)),
                AnyView(Drawn.icon(.grid)),
                AnyView(Drawn.icon(.map))
            ]))
        }
    }

    private var c29: some View {
        row("29 Scrolling chip tabs: icons, no labels", id: "SEG-FAIL-29") {
            AnyView(ChipTabs(selection: selection("SEG-FAIL-29"), items: [
                AnyView(Drawn.icon(.home)),
                AnyView(Drawn.icon(.bag)),
                AnyView(Drawn.icon(.heart)),
                AnyView(Drawn.icon(.gift)),
                AnyView(Drawn.icon(.cart)),
                AnyView(Drawn.icon(.person))
            ]))
        }
    }

    private var c30: some View {
        row("30 Custom bottom tab bar: icons only", id: "SEG-FAIL-30") {
            AnyView(CustomTabStrip(selection: selection("SEG-FAIL-30"), vertical: true, items: [
                AnyView(Drawn.icon(.home)),
                AnyView(Drawn.icon(.bag)),
                AnyView(Drawn.icon(.person))
            ]))
        }
    }

    private var c31: some View {
        row("31 UIKit UISegmentedControl in SwiftUI: nil titles", id: "SEG-FAIL-31") {
            AnyView(UIKitSegmented(selection: selection("SEG-FAIL-31"), titles: [nil, nil]))
        }
    }

    private var c32: some View {
        row("32 UIKit UISegmentedControl in SwiftUI: icons, no labels", id: "SEG-FAIL-32") {
            AnyView(UIKitSegmented(selection: selection("SEG-FAIL-32"), titles: [], images: [uiIcon(.list), uiIcon(.grid)]))
        }
    }

    private var c33: some View {
        row("33 UIKit UITabBar in SwiftUI: icons only", id: "SEG-FAIL-33") {
            AnyView(UIKitTabBar(selection: selection("SEG-FAIL-33"), items: [(nil, uiIcon(.home)), (nil, uiIcon(.bag)), (nil, uiIcon(.person))]).frame(height: 49))
        }
    }

    private var c34: some View {
        row("34 Custom strip shown as a Picker, empty names", id: "SEG-FAIL-34") {
            AnyView(CustomTabStrip(selection: selection("SEG-FAIL-34"), items: [
                AnyView(Text("Overview")),
                AnyView(Text("Reviews"))
            ])
            .accessibilityRepresentation {
                Picker("", selection: selection("SEG-FAIL-34")) { Text("").tag(0); Text("").tag(1) }
                    .pickerStyle(.segmented)
            })
        }
    }

    // MARK: - Layout

    /// One case: a small caption (for humans only) above its control.
    private func row<Content: View>(_ caption: String, id: String,
                                    @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(caption)
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            content()
                .accessibilityIdentifier(id)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// The selected segment or tab of one case. Changing it shows a toast.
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

// MARK: - Control builders

/// A segmented Picker built from the given segments.
private func segmented<Content: View>(_ selection: Binding<Int>, title: String = "",
                                      @ViewBuilder _ content: () -> Content) -> AnyView {
    AnyView(
        Picker(title, selection: selection) { content() }
            .pickerStyle(.segmented)
    )
}

/// A TabView shown inline with a fixed height, so its tab bar sits in the scroll view.
private func tabs<Content: View>(_ selection: Binding<Int>,
                                 @ViewBuilder _ content: () -> Content) -> AnyView {
    AnyView(
        TabView(selection: selection) { content() }
            .inlineTabFrame()
    )
}

private extension View {
    /// Fixed height and an outline for a TabView placed inline on the screen.
    func inlineTabFrame() -> some View {
        frame(height: 150)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(.separator)))
    }
}

/// The content shown above the tab bar for one tab.
private func tabScreen(_ text: String) -> some View {
    Text(text)
        .foregroundStyle(.secondary)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
}

/// A custom tab strip: buttons in a row, the chosen one marked selected.
/// `vertical` lays each tab out like a bottom tab bar (icon above title).
private struct CustomTabStrip: View {
    @Binding var selection: Int
    var vertical = false
    let items: [AnyView]

    var body: some View {
        HStack(spacing: vertical ? 0 : 8) {
            ForEach(items.indices, id: \.self) { index in
                Button { selection = index } label: {
                    items[index]
                        .foregroundStyle(selection == index ? Color.accentColor : Color.primary)
                        .frame(maxWidth: .infinity, minHeight: vertical ? 49 : 40)
                        .background(vertical ? Color.clear
                                    : (selection == index ? Color.accentColor.opacity(0.15) : Color(.secondarySystemBackground)),
                                    in: RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selection == index ? .isSelected : [])
            }
        }
        .padding(vertical ? 4 : 0)
        .background(vertical ? Color(.secondarySystemBackground) : Color.clear, in: RoundedRectangle(cornerRadius: 10))
        .accessibilityElement(children: .contain)
    }
}

/// A horizontal, scrolling row of chip tabs, the chosen one marked selected.
private struct ChipTabs: View {
    @Binding var selection: Int
    let items: [AnyView]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(items.indices, id: \.self) { index in
                    Button { selection = index } label: {
                        items[index]
                            .padding(.horizontal, 14)
                            .frame(minHeight: 36)
                            .background(Capsule().fill(selection == index ? Color.accentColor.opacity(0.2)
                                                                          : Color(.secondarySystemBackground)))
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(selection == index ? .isSelected : [])
                }
            }
        }
        .accessibilityElement(children: .contain)
    }
}

/// A drawn icon as a UIImage, optionally named, for the UIKit controls below.
private func uiIcon(_ kind: Drawn.Kind, label: String? = nil) -> UIImage {
    let image = Drawn.uiIcon(kind)
    image.accessibilityLabel = label
    return image
}

/// A UIKit UISegmentedControl hosted in SwiftUI. A segment with an image uses the image;
/// otherwise it uses the title (which may be nil).
private struct UIKitSegmented: UIViewRepresentable {
    @Binding var selection: Int
    var titles: [String?] = []
    var images: [UIImage?] = []

    func makeUIView(context: Context) -> UISegmentedControl {
        let control = UISegmentedControl()
        for index in 0..<max(titles.count, images.count) {
            if index < images.count, let image = images[index] {
                control.insertSegment(with: image, at: index, animated: false)
            } else {
                control.insertSegment(withTitle: index < titles.count ? titles[index] : nil, at: index, animated: false)
            }
        }
        control.selectedSegmentIndex = selection
        control.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ control: UISegmentedControl, context: Context) {
        if control.selectedSegmentIndex != selection { control.selectedSegmentIndex = selection }
    }

    func makeCoordinator() -> Coordinator { Coordinator(selection: $selection) }

    final class Coordinator: NSObject {
        let selection: Binding<Int>
        init(selection: Binding<Int>) { self.selection = selection }
        @objc func changed(_ control: UISegmentedControl) { selection.wrappedValue = control.selectedSegmentIndex }
    }
}

/// A UIKit UITabBar hosted in SwiftUI.
private struct UIKitTabBar: UIViewRepresentable {
    @Binding var selection: Int
    let items: [(String?, UIImage?)]

    func makeUIView(context: Context) -> UITabBar {
        let bar = UITabBar()
        bar.items = items.enumerated().map { index, item in
            UITabBarItem(title: item.0, image: item.1, tag: index)
        }
        bar.selectedItem = bar.items?.first
        bar.delegate = context.coordinator
        return bar
    }

    func updateUIView(_ bar: UITabBar, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(selection: $selection) }

    final class Coordinator: NSObject, UITabBarDelegate {
        let selection: Binding<Int>
        init(selection: Binding<Int>) { self.selection = selection }
        func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) { selection.wrappedValue = item.tag }
    }
}

// MARK: - Drawn icons and swatches (no names guessed by iOS)

private enum Drawn {
    enum Kind { case magnifier, heart, arrow, cart, gift, share, list, grid, map, rows, home, bag, person }

    /// A 24×24 icon drawn in code, as a template image.
    static func icon(_ kind: Kind) -> Image {
        Image(uiImage: uiIcon(kind))
    }

    /// The same icon as a UIImage, for UIKit controls.
    static func uiIcon(_ kind: Kind) -> UIImage {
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
            case .home:
                ctx.move(to: CGPoint(x: 3, y: 11)); ctx.addLine(to: CGPoint(x: 12, y: 3)); ctx.addLine(to: CGPoint(x: 21, y: 11))
                ctx.move(to: CGPoint(x: 5, y: 10)); ctx.addLine(to: CGPoint(x: 5, y: 21)); ctx.addLine(to: CGPoint(x: 19, y: 21)); ctx.addLine(to: CGPoint(x: 19, y: 10))
                ctx.strokePath()
            case .bag:
                ctx.stroke(CGRect(x: 4, y: 8, width: 16, height: 13))
                ctx.move(to: CGPoint(x: 8, y: 8)); ctx.addLine(to: CGPoint(x: 8, y: 5)); ctx.addLine(to: CGPoint(x: 16, y: 5)); ctx.addLine(to: CGPoint(x: 16, y: 8))
                ctx.strokePath()
            case .person:
                ctx.strokeEllipse(in: CGRect(x: 8, y: 3, width: 8, height: 8))
                ctx.move(to: CGPoint(x: 4, y: 21)); ctx.addCurve(to: CGPoint(x: 20, y: 21), control1: CGPoint(x: 5, y: 12), control2: CGPoint(x: 19, y: 12))
                ctx.strokePath()
            }
        }
        return ui.withRenderingMode(.alwaysTemplate)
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
    AccessibleTabControlFail()
}
