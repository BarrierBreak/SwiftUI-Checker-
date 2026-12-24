import SwiftUI
import UIKit

/// INTERACTIVE CONTROL NAME: Fail tier (SwiftUI).
///
/// Switches, sliders, text inputs, search, pickers and custom controls,
/// plus controls that only SwiftUI has: multi-line text field, number field, custom drag slider.
/// No tabs, buttons or links. WCAG 4.1.2 Name, Role, Value; 2.5.3 Label in Name.
///
/// Expected:
///   BB40311  Missing accessible name for interactive control (Fail) × 19
///   BB40121  Accessible name for interactive control and its visual label don't match (Fail) × 16
///
/// CTRL-FAIL-01  Switch, nothing beside it, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-02  Switch, visible text not linked: visible "Dark mode", name missing → BB40311 Fail
/// CTRL-FAIL-03  Slider, nothing beside it, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-04  Slider, visible text not linked: visible "Text size", name missing → BB40311 Fail
/// CTRL-FAIL-05  Text field, visible text not linked: visible "Order reference", name missing → BB40311 Fail
/// CTRL-FAIL-06  Secure field, visible text not linked: visible "Voucher PIN", name missing → BB40311 Fail
/// CTRL-FAIL-07  Text area, visible text not linked: visible "Delivery notes", name missing → BB40311 Fail
/// CTRL-FAIL-08  Search field, drawn icon only: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-09  Star rating, visible text not linked: visible "Rate your stay", name missing → BB40311 Fail
/// CTRL-FAIL-10  Custom checkbox, visible text not linked: visible "Gift wrap", name missing → BB40311 Fail
/// CTRL-FAIL-11  Slider, name is only spaces: visible "Playback speed", name "   " → BB40311 Fail
/// CTRL-FAIL-12  Switch, different name: visible "Wi-Fi", name "Network connection" → BB40121 Fail
/// CTRL-FAIL-13  Switch, shortened name: visible "Share my location", name "Location" → BB40121 Fail
/// CTRL-FAIL-14  Slider, different name: visible "Volume", name "Brightness" → BB40121 Fail
/// CTRL-FAIL-15  Text field, different name: visible "Promo code", name "Discount voucher" → BB40121 Fail
/// CTRL-FAIL-16  Secure field, different name: visible "Safe PIN", name "Secret number" → BB40121 Fail
/// CTRL-FAIL-17  Text area, different name: visible "Gift message", name "Comments" → BB40121 Fail
/// CTRL-FAIL-18  Search field, name differs from placeholder: visible "Search products", name "Find items" → BB40121 Fail
/// CTRL-FAIL-19  Star rating, different name: visible "Rate your driver", name "Score" → BB40121 Fail
/// CTRL-FAIL-20  Custom checkbox, different name: visible "Keep me updated", name "Newsletter" → BB40121 Fail
/// CTRL-FAIL-21  Wheel picker, visible text not linked: visible "Shirt size", name missing → BB40311 Fail
/// CTRL-FAIL-22  Wheel date picker, visible text not linked: visible "Pickup time", name missing → BB40311 Fail
/// CTRL-FAIL-23  Custom dial, visible text not linked: visible "Room temperature", name missing → BB40311 Fail
/// CTRL-FAIL-24  Signature pad, visible text not linked: visible "Signature", name missing → BB40311 Fail
/// CTRL-FAIL-25  Multi-line text field, visible text not linked: visible "Feedback", name missing → BB40311 Fail
/// CTRL-FAIL-26  Number field, visible text not linked: visible "Quantity", name missing → BB40311 Fail
/// CTRL-FAIL-27  Custom drag slider, visible text not linked: visible "Zoom level", name missing → BB40311 Fail
/// CTRL-FAIL-28  Tappable shape, no role, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-29  Wheel picker, different name: visible "Meal type", name "Food choice" → BB40121 Fail
/// CTRL-FAIL-30  Wheel date picker, different name: visible "Reminder time", name "Clock setting" → BB40121 Fail
/// CTRL-FAIL-31  Custom dial, different name: visible "Oven heat", name "Power" → BB40121 Fail
/// CTRL-FAIL-32  Signature pad, different name: visible "Sign here", name "Drawing area" → BB40121 Fail
/// CTRL-FAIL-33  Multi-line text field, different name: visible "Special requests", name "Extra text" → BB40121 Fail
/// CTRL-FAIL-34  Number field, different name: visible "Guests", name "Amount" → BB40121 Fail
/// CTRL-FAIL-35  Custom drag slider, different name: visible "Contrast", name "Screen setting" → BB40121 Fail
struct AccessibleInteractiveControlFail: View {

    @State private var isOn = Array(repeating: false, count: 6)
    @State private var level = Array(repeating: 0.5, count: 6)
    @State private var text = Array(repeating: "", count: 10)
    @State private var stars = Array(repeating: 3, count: 2)
    @State private var choice = Array(repeating: 1, count: 2)
    @State private var time = Array(repeating: Date(), count: 2)
    @State private var dial = Array(repeating: 5, count: 2)
    @State private var number = Array(repeating: 1, count: 2)
    @State private var toast = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    cases1
                    cases2
                    cases3
                    cases4
                    cases5
                }
                .padding()
            }
            .navigationTitle("Control names: fail")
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
        // CTRL-FAIL-01 → BB40311 Fail
        testCase("01  Switch, nothing beside it, no name") {
            Toggle("", isOn: $isOn[0])
                .labelsHidden()
                .accessibilityIdentifier("CTRL-FAIL-01")
        }

        // CTRL-FAIL-02 → BB40311 Fail
        testCase("02  Switch, visible text not linked") {
            Text("Dark mode")
            Toggle("", isOn: $isOn[1])
                .labelsHidden()
                .accessibilityIdentifier("CTRL-FAIL-02")
        }

        // CTRL-FAIL-03 → BB40311 Fail
        testCase("03  Slider, nothing beside it, no name") {
            Slider(value: $level[0])
                .accessibilityIdentifier("CTRL-FAIL-03")
        }

        // CTRL-FAIL-04 → BB40311 Fail
        testCase("04  Slider, visible text not linked") {
            Text("Text size")
            Slider(value: $level[1])
                .accessibilityIdentifier("CTRL-FAIL-04")
        }

        // CTRL-FAIL-05 → BB40311 Fail
        testCase("05  Text field, visible text not linked") {
            Text("Order reference")
            TextField("", text: $text[0])
                .padding(10)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-FAIL-05")
        }

        // CTRL-FAIL-06 → BB40311 Fail
        testCase("06  Secure field, visible text not linked") {
            Text("Voucher PIN")
            SecureField("", text: $text[1])
                .padding(10)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-FAIL-06")
        }

        // CTRL-FAIL-07 → BB40311 Fail
        testCase("07  Text area, visible text not linked") {
            Text("Delivery notes")
            TextEditor(text: $text[2])
                .frame(height: 80)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-FAIL-07")
        }
    }

    // MARK: - Cases, part 2

    @ViewBuilder private var cases2: some View {
        // CTRL-FAIL-08 → BB40311 Fail
        testCase("08  Search field, drawn icon only") {
            HStack {
                MagnifierShape()
                    .stroke(Color.primary, lineWidth: 2)
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)
                TextField("", text: $text[3])
                    .accessibilityAddTraits(.isSearchField)
                    .accessibilityIdentifier("CTRL-FAIL-08")
            }
            .padding(10)
            .border(Color.primary)
        }

        // CTRL-FAIL-09 → BB40311 Fail
        testCase("09  Star rating, visible text not linked") {
            Text("Rate your stay")
            StarRating(value: $stars[0])
                .accessibilityIdentifier("CTRL-FAIL-09")
        }

        // CTRL-FAIL-10 → BB40311 Fail
        testCase("10  Custom checkbox, visible text not linked") {
            Text("Gift wrap")
            CheckboxView(isOn: $isOn[2])
                .accessibilityRepresentation {
                    Toggle("", isOn: $isOn[2])
                        .accessibilityIdentifier("CTRL-FAIL-10")
                }
        }

        // CTRL-FAIL-11 → BB40311 Fail
        testCase("11  Slider, name is only spaces") {
            Text("Playback speed")
            Slider(value: $level[2])
                .accessibilityLabel("   ")
                .accessibilityIdentifier("CTRL-FAIL-11")
        }

        // CTRL-FAIL-12 → BB40121 Fail
        testCase("12  Switch, different name") {
            Toggle("Wi-Fi", isOn: $isOn[3])
                .accessibilityLabel("Network connection")
                .accessibilityIdentifier("CTRL-FAIL-12")
        }

        // CTRL-FAIL-13 → BB40121 Fail
        testCase("13  Switch, shortened name") {
            Toggle("Share my location", isOn: $isOn[4])
                .accessibilityLabel("Location")
                .accessibilityIdentifier("CTRL-FAIL-13")
        }

        // CTRL-FAIL-14 → BB40121 Fail
        testCase("14  Slider, different name") {
            Text("Volume")
            Slider(value: $level[3])
                .accessibilityLabel("Brightness")
                .accessibilityIdentifier("CTRL-FAIL-14")
        }
    }

    // MARK: - Cases, part 3

    @ViewBuilder private var cases3: some View {
        // CTRL-FAIL-15 → BB40121 Fail
        testCase("15  Text field, different name") {
            Text("Promo code")
            TextField("", text: $text[4])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Discount voucher")
                .accessibilityIdentifier("CTRL-FAIL-15")
        }

        // CTRL-FAIL-16 → BB40121 Fail
        testCase("16  Secure field, different name") {
            Text("Safe PIN")
            SecureField("", text: $text[5])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Secret number")
                .accessibilityIdentifier("CTRL-FAIL-16")
        }

        // CTRL-FAIL-17 → BB40121 Fail
        testCase("17  Text area, different name") {
            Text("Gift message")
            TextEditor(text: $text[6])
                .frame(height: 80)
                .border(Color.primary)
                .accessibilityLabel("Comments")
                .accessibilityIdentifier("CTRL-FAIL-17")
        }

        // CTRL-FAIL-18 → BB40121 Fail
        testCase("18  Search field, name differs from placeholder") {
            HStack {
                MagnifierShape()
                    .stroke(Color.primary, lineWidth: 2)
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)
                TextField("Search products", text: $text[7])
                    .accessibilityAddTraits(.isSearchField)
                    .accessibilityLabel("Find items")
                    .accessibilityIdentifier("CTRL-FAIL-18")
            }
            .padding(10)
            .border(Color.primary)
        }

        // CTRL-FAIL-19 → BB40121 Fail
        testCase("19  Star rating, different name") {
            Text("Rate your driver")
            StarRating(value: $stars[1])
                .accessibilityLabel("Score")
                .accessibilityIdentifier("CTRL-FAIL-19")
        }

        // CTRL-FAIL-20 → BB40121 Fail
        testCase("20  Custom checkbox, different name") {
            CheckboxView(isOn: $isOn[5], text: "Keep me updated")
                .accessibilityRepresentation {
                    Toggle("Newsletter", isOn: $isOn[5])
                        .accessibilityIdentifier("CTRL-FAIL-20")
                }
        }

        // CTRL-FAIL-21 → BB40311 Fail
        testCase("21  Wheel picker, visible text not linked") {
            Text("Shirt size")
            Picker("", selection: $choice[0]) {
                ForEach(1...4, id: \.self) { Text("Choice \($0)").tag($0) }
            }
            .pickerStyle(.wheel)
            .frame(height: 120)
            .accessibilityIdentifier("CTRL-FAIL-21")
        }
    }

    // MARK: - Cases, part 4

    @ViewBuilder private var cases4: some View {
        // CTRL-FAIL-22 → BB40311 Fail
        testCase("22  Wheel date picker, visible text not linked") {
            Text("Pickup time")
            DatePicker("", selection: $time[0], displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()
                .accessibilityIdentifier("CTRL-FAIL-22")
        }

        // CTRL-FAIL-23 → BB40311 Fail
        testCase("23  Custom dial, visible text not linked") {
            Text("Room temperature")
            DialView(value: $dial[0])
                .accessibilityIdentifier("CTRL-FAIL-23")
        }

        // CTRL-FAIL-24 → BB40311 Fail
        testCase("24  Signature pad, visible text not linked") {
            Text("Signature")
            SignaturePad()
                .accessibilityIdentifier("CTRL-FAIL-24")
        }

        // CTRL-FAIL-25 → BB40311 Fail
        testCase("25  Multi-line text field, visible text not linked") {
            Text("Feedback")
            TextField("", text: $text[8], axis: .vertical)
                .lineLimit(3...5)
                .padding(10)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-FAIL-25")
        }

        // CTRL-FAIL-26 → BB40311 Fail
        testCase("26  Number field, visible text not linked") {
            Text("Quantity")
            TextField("", value: $number[0], format: .number)
                .keyboardType(.numbersAndPunctuation)
                .padding(10)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-FAIL-26")
        }

        // CTRL-FAIL-27 → BB40311 Fail
        testCase("27  Custom drag slider, visible text not linked") {
            Text("Zoom level")
            CapsuleSliderView(value: $level[4])
                .accessibilityRepresentation {
                    Slider(value: $level[4])
                        .accessibilityIdentifier("CTRL-FAIL-27")
                }
        }

        // CTRL-FAIL-28 → BB40311 Fail
        testCase("28  Tappable shape, no role, no name") {
            Circle()
                .fill(Color.primary)
                .frame(width: 44, height: 44)
                .contentShape(Circle())
                .onTapGesture { show("Shape tapped") }
                .accessibilityElement()
                .accessibilityIdentifier("CTRL-FAIL-28")
        }
    }

    // MARK: - Cases, part 5

    @ViewBuilder private var cases5: some View {
        // CTRL-FAIL-29 → BB40121 Fail
        testCase("29  Wheel picker, different name") {
            Text("Meal type")
            Picker("Food choice", selection: $choice[1]) {
                ForEach(1...4, id: \.self) { Text("Choice \($0)").tag($0) }
            }
            .pickerStyle(.wheel)
            .frame(height: 120)
            .accessibilityIdentifier("CTRL-FAIL-29")
        }

        // CTRL-FAIL-30 → BB40121 Fail
        testCase("30  Wheel date picker, different name") {
            Text("Reminder time")
            DatePicker("Clock setting", selection: $time[1], displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()
                .accessibilityIdentifier("CTRL-FAIL-30")
        }

        // CTRL-FAIL-31 → BB40121 Fail
        testCase("31  Custom dial, different name") {
            Text("Oven heat")
            DialView(value: $dial[1])
                .accessibilityLabel("Power")
                .accessibilityIdentifier("CTRL-FAIL-31")
        }

        // CTRL-FAIL-32 → BB40121 Fail
        testCase("32  Signature pad, different name") {
            Text("Sign here")
            SignaturePad()
                .accessibilityLabel("Drawing area")
                .accessibilityIdentifier("CTRL-FAIL-32")
        }

        // CTRL-FAIL-33 → BB40121 Fail
        testCase("33  Multi-line text field, different name") {
            Text("Special requests")
            TextField("", text: $text[9], axis: .vertical)
                .lineLimit(3...5)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Extra text")
                .accessibilityIdentifier("CTRL-FAIL-33")
        }

        // CTRL-FAIL-34 → BB40121 Fail
        testCase("34  Number field, different name") {
            Text("Guests")
            TextField("", value: $number[1], format: .number)
                .keyboardType(.numbersAndPunctuation)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Amount")
                .accessibilityIdentifier("CTRL-FAIL-34")
        }

        // CTRL-FAIL-35 → BB40121 Fail
        testCase("35  Custom drag slider, different name") {
            Text("Contrast")
            CapsuleSliderView(value: $level[5])
                .accessibilityRepresentation {
                    Slider(value: $level[5])
                        .accessibilityLabel("Screen setting")
                        .accessibilityIdentifier("CTRL-FAIL-35")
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
