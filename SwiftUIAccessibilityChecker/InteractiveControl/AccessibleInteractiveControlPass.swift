import SwiftUI
import UIKit

/// INTERACTIVE CONTROL NAME: Pass tier (SwiftUI).
///
/// Switches, sliders, text inputs, search, pickers and custom controls,
/// plus controls that only SwiftUI has: multi-line text field, number field, custom drag slider.
/// No tabs, buttons or links. WCAG 4.1.2 Name, Role, Value; 2.5.3 Label in Name.
///
/// Expected:
///   BB40051  Verify if accessible name specified for interactive control is descriptive (Validate) × 21
///
/// CTRL-PASS-01  Switch, name from its own text: visible "Dark mode", name "Dark mode" → BB40051 Validate
/// CTRL-PASS-02  Switch, name set with a label: visible "Update apps automatically", name "Update apps automatically" → BB40051 Validate
/// CTRL-PASS-03  Slider, name set with a label: visible "Text size", name "Text size" → BB40051 Validate
/// CTRL-PASS-04  Slider, name starts with visible text: visible "Volume", name "Volume, media" → BB40051 Validate
/// CTRL-PASS-05  Slider, other naming method: visible "Map zoom", name "Map zoom" → BB40051 Validate
/// CTRL-PASS-06  Slider, drawn icon, name set: visible none, name "Screen brightness" → BB40051 Validate
/// CTRL-PASS-07  Text field, name set: visible "Order reference", name "Order reference" → BB40051 Validate
/// CTRL-PASS-08  Text field, name adds required: visible "Table number", name "Table number, required" → BB40051 Validate
/// CTRL-PASS-09  Secure field, name set: visible "Voucher PIN", name "Voucher PIN" → BB40051 Validate
/// CTRL-PASS-10  Text area, name set: visible "Delivery notes", name "Delivery notes" → BB40051 Validate
/// CTRL-PASS-11  Search field, name matches placeholder: visible "Search products", name "Search products" → BB40051 Validate
/// CTRL-PASS-12  Star rating, name set: visible "Rate your stay", name "Rate your stay" → BB40051 Validate
/// CTRL-PASS-13  Custom checkbox, name set: visible "Gift wrap", name "Gift wrap" → BB40051 Validate
/// CTRL-PASS-14  Custom checkbox, name adds detail: visible "Keep me updated", name "Keep me updated by email" → BB40051 Validate
/// CTRL-PASS-15  Wheel picker, name set: visible "Shirt size", name "Shirt size" → BB40051 Validate
/// CTRL-PASS-16  Wheel date picker, name set: visible "Pickup time", name "Pickup time" → BB40051 Validate
/// CTRL-PASS-17  Custom dial, name set: visible "Room temperature", name "Room temperature" → BB40051 Validate
/// CTRL-PASS-18  Signature pad, name set: visible "Sign here", name "Sign here with your finger" → BB40051 Validate
/// CTRL-PASS-19  Multi-line text field, name set: visible "Special requests", name "Special requests" → BB40051 Validate
/// CTRL-PASS-20  Number field, name set: visible "Quantity", name "Quantity" → BB40051 Validate
/// CTRL-PASS-21  Custom drag slider, name set: visible "Contrast", name "Contrast" → BB40051 Validate
struct AccessibleInteractiveControlPass: View {

    @State private var isOn = Array(repeating: false, count: 4)
    @State private var level = Array(repeating: 0.5, count: 5)
    @State private var text = Array(repeating: "", count: 6)
    @State private var stars = Array(repeating: 3, count: 1)
    @State private var choice = Array(repeating: 1, count: 1)
    @State private var time = Array(repeating: Date(), count: 1)
    @State private var dial = Array(repeating: 5, count: 1)
    @State private var number = Array(repeating: 1, count: 1)
    @State private var toast = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    cases1
                    cases2
                    cases3
                }
                .padding()
            }
            .navigationTitle("Control names: pass")
            .navigationBarTitleDisplayMode(.inline)
        }
        .overlay(alignment: .bottom) {
            if !toast.isEmpty {
                Text(toast)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.black)
                    .padding()
                    .accessibilityHidden(true)   // already announced
            }
        }
        .onChange(of: isOn) { _ in show("Setting changed") }
        .onChange(of: stars) { _ in show("Rating changed") }
        // VoiceOver already reads new slider, dial and wheel values, so these are visual only.
        .onChange(of: level) { _ in show("Level changed", announce: false) }
        .onChange(of: dial) { _ in show("Dial changed", announce: false) }
        .onChange(of: choice) { _ in show("Choice changed", announce: false) }
        .onChange(of: time) { _ in show("Time changed", announce: false) }
        .onSubmit { show("Text saved") }
    }

    // MARK: - Cases, part 1

    @ViewBuilder private var cases1: some View {
        // CTRL-PASS-01 → BB40051 Validate
        testCase("01  Switch, name from its own text") {
            Toggle("Dark mode", isOn: $isOn[0])
                .accessibilityIdentifier("CTRL-PASS-01")
        }

        // CTRL-PASS-02 → BB40051 Validate
        testCase("02  Switch, name set with a label") {
            Text("Update apps automatically")
            Toggle("", isOn: $isOn[1])
                .labelsHidden()
                .accessibilityLabel("Update apps automatically")
                .accessibilityIdentifier("CTRL-PASS-02")
        }

        // CTRL-PASS-03 → BB40051 Validate
        testCase("03  Slider, name set with a label") {
            Text("Text size")
            Slider(value: $level[0])
                .accessibilityLabel("Text size")
                .accessibilityIdentifier("CTRL-PASS-03")
        }

        // CTRL-PASS-04 → BB40051 Validate
        testCase("04  Slider, name starts with visible text") {
            Text("Volume")
            Slider(value: $level[1])
                .accessibilityLabel("Volume, media")
                .accessibilityIdentifier("CTRL-PASS-04")
        }

        // CTRL-PASS-05 → BB40051 Validate
        testCase("05  Slider, other naming method") {
            Text("Map zoom")
            Slider(value: $level[2], label: { Text("Map zoom") })
                .accessibilityIdentifier("CTRL-PASS-05")
        }

        // CTRL-PASS-06 → BB40051 Validate
        testCase("06  Slider, drawn icon, name set") {
            Circle()
                .stroke(Color.primary, lineWidth: 3)
                .frame(width: 20, height: 20)
                .accessibilityHidden(true)
            Slider(value: $level[3])
                .accessibilityLabel("Screen brightness")
                .accessibilityIdentifier("CTRL-PASS-06")
        }

        // CTRL-PASS-07 → BB40051 Validate
        testCase("07  Text field, name set") {
            Text("Order reference")
            TextField("", text: $text[0])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Order reference")
                .accessibilityIdentifier("CTRL-PASS-07")
        }
    }

    // MARK: - Cases, part 2

    @ViewBuilder private var cases2: some View {
        // CTRL-PASS-08 → BB40051 Validate
        testCase("08  Text field, name adds required") {
            Text("Table number")
            TextField("", text: $text[1])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Table number, required")
                .accessibilityIdentifier("CTRL-PASS-08")
        }

        // CTRL-PASS-09 → BB40051 Validate
        testCase("09  Secure field, name set") {
            Text("Voucher PIN")
            SecureField("", text: $text[2])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Voucher PIN")
                .accessibilityIdentifier("CTRL-PASS-09")
        }

        // CTRL-PASS-10 → BB40051 Validate
        testCase("10  Text area, name set") {
            Text("Delivery notes")
            TextEditor(text: $text[3])
                .frame(height: 80)
                .border(Color.primary)
                .accessibilityLabel("Delivery notes")
                .accessibilityIdentifier("CTRL-PASS-10")
        }

        // CTRL-PASS-11 → BB40051 Validate
        testCase("11  Search field, name matches placeholder") {
            HStack {
                MagnifierShape()
                    .stroke(Color.primary, lineWidth: 2)
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)
                TextField("Search products", text: $text[4])
                    .accessibilityAddTraits(.isSearchField)
                    .accessibilityLabel("Search products")
                    .accessibilityIdentifier("CTRL-PASS-11")
            }
            .padding(10)
            .border(Color.primary)
        }

        // CTRL-PASS-12 → BB40051 Validate
        testCase("12  Star rating, name set") {
            Text("Rate your stay")
            StarRating(value: $stars[0])
                .accessibilityLabel("Rate your stay")
                .accessibilityIdentifier("CTRL-PASS-12")
        }

        // CTRL-PASS-13 → BB40051 Validate
        testCase("13  Custom checkbox, name set") {
            CheckboxView(isOn: $isOn[2], text: "Gift wrap")
                .accessibilityRepresentation {
                    Toggle("Gift wrap", isOn: $isOn[2])
                        .accessibilityIdentifier("CTRL-PASS-13")
                }
        }

        // CTRL-PASS-14 → BB40051 Validate
        testCase("14  Custom checkbox, name adds detail") {
            CheckboxView(isOn: $isOn[3], text: "Keep me updated")
                .accessibilityRepresentation {
                    Toggle("Keep me updated by email", isOn: $isOn[3])
                        .accessibilityIdentifier("CTRL-PASS-14")
                }
        }
    }

    // MARK: - Cases, part 3

    @ViewBuilder private var cases3: some View {
        // CTRL-PASS-15 → BB40051 Validate
        testCase("15  Wheel picker, name set") {
            Text("Shirt size")
            Picker("Shirt size", selection: $choice[0]) {
                ForEach(1...4, id: \.self) { Text("Choice \($0)").tag($0) }
            }
            .pickerStyle(.wheel)
            .frame(height: 120)
            .accessibilityIdentifier("CTRL-PASS-15")
        }

        // CTRL-PASS-16 → BB40051 Validate
        testCase("16  Wheel date picker, name set") {
            Text("Pickup time")
            DatePicker("Pickup time", selection: $time[0], displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()
                .accessibilityIdentifier("CTRL-PASS-16")
        }

        // CTRL-PASS-17 → BB40051 Validate
        testCase("17  Custom dial, name set") {
            Text("Room temperature")
            DialView(value: $dial[0])
                .accessibilityLabel("Room temperature")
                .accessibilityIdentifier("CTRL-PASS-17")
        }

        // CTRL-PASS-18 → BB40051 Validate
        testCase("18  Signature pad, name set") {
            Text("Sign here")
            SignaturePad()
                .accessibilityLabel("Sign here with your finger")
                .accessibilityIdentifier("CTRL-PASS-18")
        }

        // CTRL-PASS-19 → BB40051 Validate
        testCase("19  Multi-line text field, name set") {
            Text("Special requests")
            TextField("", text: $text[5], axis: .vertical)
                .lineLimit(3...5)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Special requests")
                .accessibilityIdentifier("CTRL-PASS-19")
        }

        // CTRL-PASS-20 → BB40051 Validate
        testCase("20  Number field, name set") {
            Text("Quantity")
            TextField("", value: $number[0], format: .number)
                .keyboardType(.numbersAndPunctuation)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Quantity")
                .accessibilityIdentifier("CTRL-PASS-20")
        }

        // CTRL-PASS-21 → BB40051 Validate
        testCase("21  Custom drag slider, name set") {
            Text("Contrast")
            CapsuleSliderView(value: $level[4])
                .accessibilityRepresentation {
                    Slider(value: $level[4])
                        .accessibilityLabel("Contrast")
                        .accessibilityIdentifier("CTRL-PASS-21")
                }
        }
    }

    // MARK: - Screen helpers

    private func testCase<Content: View>(_ caption: String,
                                         @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(caption)
                .font(.caption)
                .accessibilityHidden(true)
            content()
        }
    }

    private func show(_ message: String, announce: Bool = true) {
        toast = message
        if announce {
            UIAccessibility.post(notification: .announcement, argument: message)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            if toast == message { toast = "" }
        }
    }
}

// MARK: - Helpers (private to this file)

/// Drawn star, so iOS cannot guess a name from an SF Symbol.
private struct StarShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outer = min(rect.width, rect.height) / 2
        for i in 0..<10 {
            let radius = i % 2 == 0 ? outer : outer * 0.42
            let angle = Double(i) * Double.pi / 5 - Double.pi / 2
            let point = CGPoint(x: center.x + radius * CGFloat(cos(angle)),
                                y: center.y + radius * CGFloat(sin(angle)))
            if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        path.closeSubpath()
        return path
    }
}

/// Adjustable rating. It has a value but no name; each case sets the name.
private struct StarRating: View {
    @Binding var value: Int

    var body: some View {
        HStack(spacing: 0) {
            ForEach(1...5, id: \.self) { index in
                StarShape()
                    .fill(index <= value ? Color.primary : Color.clear)
                    .overlay(StarShape().stroke(Color.primary, lineWidth: 1.5))
                    .padding(8)
                    .frame(width: 44, height: 44)
            }
        }
        .contentShape(Rectangle())
        .gesture(DragGesture(minimumDistance: 0).onEnded { drag in
            value = min(5, max(1, Int(drag.location.x / 44) + 1))
        })
        .accessibilityElement(children: .ignore)
        .accessibilityValue("\(value) of 5")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: value = min(5, value + 1)
            case .decrement: value = max(1, value - 1)
            @unknown default: break
            }
        }
    }
}

/// Drawn checkbox. Each case exposes it as a switch with accessibilityRepresentation.
private struct CheckboxView: View {
    @Binding var isOn: Bool
    var text: String? = nil

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Rectangle().stroke(Color.primary, lineWidth: 2)
                if isOn { Rectangle().fill(Color.primary).padding(5) }
            }
            .frame(width: 24, height: 24)
            if let text { Text(text) }
        }
        .frame(minWidth: 44, minHeight: 44, alignment: .leading)
        .contentShape(Rectangle())
        .onTapGesture { isOn.toggle() }
    }
}

/// Drawn dial (0 to 10). Drag up or down to turn it. It has a value but no name.
private struct DialView: View {
    @Binding var value: Int
    @State private var startValue: Int?

    var body: some View {
        ZStack {
            Circle().stroke(Color.primary, lineWidth: 3)
            Rectangle()
                .fill(Color.primary)
                .frame(width: 4, height: 24)
                .offset(y: -22)
                .rotationEffect(.degrees(Double(value - 5) * 27))
        }
        .frame(width: 80, height: 80)
        .contentShape(Circle())
        .gesture(DragGesture(minimumDistance: 2)
            .onChanged { drag in
                let start = startValue ?? value
                startValue = start
                value = min(10, max(0, start - Int(drag.translation.height / 12)))
            }
            .onEnded { _ in startValue = nil })
        .accessibilityElement(children: .ignore)
        .accessibilityValue("\(value) of 10")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: value = min(10, value + 1)
            case .decrement: value = max(0, value - 1)
            @unknown default: break
            }
        }
    }
}

/// Drawing area that takes direct touch. It has a value but no name.
private struct SignaturePad: View {
    @State private var strokes: [[CGPoint]] = []
    @State private var isDrawing = false

    var body: some View {
        Path { path in
            for stroke in strokes { path.addLines(stroke) }
        }
        .stroke(Color.primary, lineWidth: 2)
        .frame(maxWidth: .infinity, minHeight: 100, maxHeight: 100)
        .border(Color.primary)
        .contentShape(Rectangle())
        .clipped()
        .gesture(DragGesture(minimumDistance: 0)
            .onChanged { drag in
                if !isDrawing {
                    strokes.append([])
                    isDrawing = true
                }
                strokes[strokes.count - 1].append(drag.location)
            }
            .onEnded { _ in isDrawing = false })
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.allowsDirectInteraction)
        .accessibilityValue(strokes.isEmpty ? "Empty" : "Signed")
    }
}

/// Drawn slider. Each case exposes it as a Slider with accessibilityRepresentation.
private struct CapsuleSliderView: View {
    @Binding var value: Double

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule().stroke(Color.primary, lineWidth: 2)
                Capsule()
                    .fill(Color.primary)
                    .frame(width: max(44, proxy.size.width * CGFloat(value)))
            }
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { drag in
                value = min(1, max(0, Double(drag.location.x / proxy.size.width)))
            })
        }
        .frame(height: 44)
    }
}

/// Drawn magnifying glass.
private struct MagnifierShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let side = min(rect.width, rect.height)
        path.addEllipse(in: CGRect(x: rect.minX, y: rect.minY, width: side * 0.7, height: side * 0.7))
        path.move(to: CGPoint(x: rect.minX + side * 0.6, y: rect.minY + side * 0.6))
        path.addLine(to: CGPoint(x: rect.minX + side, y: rect.minY + side))
        return path
    }
}
