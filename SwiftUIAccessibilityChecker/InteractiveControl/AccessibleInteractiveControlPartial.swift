import SwiftUI
import UIKit

/// INTERACTIVE CONTROL NAME: Partial tier (SwiftUI).
///
/// Switches, sliders, text inputs, search, pickers and custom controls,
/// plus controls that only SwiftUI has: multi-line text field, number field, custom drag slider.
/// No tabs, buttons or links. WCAG 4.1.2 Name, Role, Value; 2.5.3 Label in Name.
///
/// Expected:
///   BB40311  Missing accessible name for interactive control (Fail) × 9
///   BB40121  Accessible name for interactive control and its visual label don't match (Fail) × 8
///   BB40051  Verify if accessible name specified for interactive control is descriptive (Validate) × 17
///
/// CTRL-PART-01-PASS  Switch, name matches: visible "Dark mode", name "Dark mode" → BB40051 Validate
/// CTRL-PART-02-FAIL  Switch, visible text not linked: visible "Dark mode", name missing → BB40311 Fail
/// CTRL-PART-03-PASS  Slider, name matches: visible "Text size", name "Text size" → BB40051 Validate
/// CTRL-PART-04-FAIL  Slider, visible text not linked: visible "Text size", name missing → BB40311 Fail
/// CTRL-PART-05-PASS  Text field, name matches: visible "Order reference", name "Order reference" → BB40051 Validate
/// CTRL-PART-06-FAIL  Text field, visible text not linked: visible "Order reference", name missing → BB40311 Fail
/// CTRL-PART-07-PASS  Star rating, name matches: visible "Rate your stay", name "Rate your stay" → BB40051 Validate
/// CTRL-PART-08-FAIL  Star rating, visible text not linked: visible "Rate your stay", name missing → BB40311 Fail
/// CTRL-PART-09-PASS  Switch, name matches: visible "Wi-Fi", name "Wi-Fi" → BB40051 Validate
/// CTRL-PART-10-FAIL  Switch, different name: visible "Wi-Fi", name "Network connection" → BB40121 Fail
/// CTRL-PART-11-PASS  Slider, name matches: visible "Volume", name "Volume" → BB40051 Validate
/// CTRL-PART-12-FAIL  Slider, different name: visible "Volume", name "Brightness" → BB40121 Fail
/// CTRL-PART-13-PASS  Secure field, name matches: visible "Voucher PIN", name "Voucher PIN" → BB40051 Validate
/// CTRL-PART-14-FAIL  Secure field, different name: visible "Voucher PIN", name "Secret number" → BB40121 Fail
/// CTRL-PART-15-PASS  Custom checkbox, name matches: visible "Gift wrap", name "Gift wrap" → BB40051 Validate
/// CTRL-PART-16-FAIL  Custom checkbox, different name: visible "Gift wrap", name "Extra packaging" → BB40121 Fail
/// CTRL-PART-17-PASS  Text area, name matches: visible "Delivery notes", name "Delivery notes" → BB40051 Validate
/// CTRL-PART-18-FAIL  Text area, visible text not linked: visible "Delivery notes", name missing → BB40311 Fail
/// CTRL-PART-19-PASS  Search field, name matches: visible "Search products", name "Search products" → BB40051 Validate
/// CTRL-PART-20-FAIL  Search field, different name: visible "Search products", name "Find items" → BB40121 Fail
/// CTRL-PART-21-PASS  Wheel picker, name matches: visible "Meal type", name "Meal type" → BB40051 Validate
/// CTRL-PART-22-FAIL  Wheel picker, visible text not linked: visible "Meal type", name missing → BB40311 Fail
/// CTRL-PART-23-PASS  Wheel date picker, name matches: visible "Reminder time", name "Reminder time" → BB40051 Validate
/// CTRL-PART-24-FAIL  Wheel date picker, different name: visible "Reminder time", name "Clock setting" → BB40121 Fail
/// CTRL-PART-25-PASS  Custom dial, name matches: visible "Oven heat", name "Oven heat" → BB40051 Validate
/// CTRL-PART-26-FAIL  Custom dial, visible text not linked: visible "Oven heat", name missing → BB40311 Fail
/// CTRL-PART-27-PASS  Signature pad, name matches: visible "Sign here", name "Sign here" → BB40051 Validate
/// CTRL-PART-28-FAIL  Signature pad, different name: visible "Sign here", name "Drawing area" → BB40121 Fail
/// CTRL-PART-29-PASS  Multi-line text field, name matches: visible "Special requests", name "Special requests" → BB40051 Validate
/// CTRL-PART-30-FAIL  Multi-line text field, visible text not linked: visible "Special requests", name missing → BB40311 Fail
/// CTRL-PART-31-PASS  Number field, name matches: visible "Guests", name "Guests" → BB40051 Validate
/// CTRL-PART-32-FAIL  Number field, different name: visible "Guests", name "Amount" → BB40121 Fail
/// CTRL-PART-33-PASS  Custom drag slider, name matches: visible "Contrast", name "Contrast" → BB40051 Validate
/// CTRL-PART-34-FAIL  Custom drag slider, visible text not linked: visible "Contrast", name missing → BB40311 Fail
struct AccessibleInteractiveControlPartial: View {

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
            .navigationTitle("Control names: partial")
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
        // CTRL-PART-01-PASS → BB40051 Validate
        testCase("01  Switch, name matches") {
            Toggle("Dark mode", isOn: $isOn[0])
                .accessibilityIdentifier("CTRL-PART-01-PASS")
        }

        // CTRL-PART-02-FAIL → BB40311 Fail
        testCase("02  Switch, visible text not linked") {
            Text("Dark mode")
            Toggle("", isOn: $isOn[1])
                .labelsHidden()
                .accessibilityIdentifier("CTRL-PART-02-FAIL")
        }

        // CTRL-PART-03-PASS → BB40051 Validate
        testCase("03  Slider, name matches") {
            Text("Text size")
            Slider(value: $level[0])
                .accessibilityLabel("Text size")
                .accessibilityIdentifier("CTRL-PART-03-PASS")
        }

        // CTRL-PART-04-FAIL → BB40311 Fail
        testCase("04  Slider, visible text not linked") {
            Text("Text size")
            Slider(value: $level[1])
                .accessibilityIdentifier("CTRL-PART-04-FAIL")
        }

        // CTRL-PART-05-PASS → BB40051 Validate
        testCase("05  Text field, name matches") {
            Text("Order reference")
            TextField("", text: $text[0])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Order reference")
                .accessibilityIdentifier("CTRL-PART-05-PASS")
        }

        // CTRL-PART-06-FAIL → BB40311 Fail
        testCase("06  Text field, visible text not linked") {
            Text("Order reference")
            TextField("", text: $text[1])
                .padding(10)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-PART-06-FAIL")
        }

        // CTRL-PART-07-PASS → BB40051 Validate
        testCase("07  Star rating, name matches") {
            Text("Rate your stay")
            StarRating(value: $stars[0])
                .accessibilityLabel("Rate your stay")
                .accessibilityIdentifier("CTRL-PART-07-PASS")
        }
    }

    // MARK: - Cases, part 2

    @ViewBuilder private var cases2: some View {
        // CTRL-PART-08-FAIL → BB40311 Fail
        testCase("08  Star rating, visible text not linked") {
            Text("Rate your stay")
            StarRating(value: $stars[1])
                .accessibilityIdentifier("CTRL-PART-08-FAIL")
        }

        // CTRL-PART-09-PASS → BB40051 Validate
        testCase("09  Switch, name matches") {
            Toggle("Wi-Fi", isOn: $isOn[2])
                .accessibilityIdentifier("CTRL-PART-09-PASS")
        }

        // CTRL-PART-10-FAIL → BB40121 Fail
        testCase("10  Switch, different name") {
            Toggle("Wi-Fi", isOn: $isOn[3])
                .accessibilityLabel("Network connection")
                .accessibilityIdentifier("CTRL-PART-10-FAIL")
        }

        // CTRL-PART-11-PASS → BB40051 Validate
        testCase("11  Slider, name matches") {
            Text("Volume")
            Slider(value: $level[2])
                .accessibilityLabel("Volume")
                .accessibilityIdentifier("CTRL-PART-11-PASS")
        }

        // CTRL-PART-12-FAIL → BB40121 Fail
        testCase("12  Slider, different name") {
            Text("Volume")
            Slider(value: $level[3])
                .accessibilityLabel("Brightness")
                .accessibilityIdentifier("CTRL-PART-12-FAIL")
        }

        // CTRL-PART-13-PASS → BB40051 Validate
        testCase("13  Secure field, name matches") {
            Text("Voucher PIN")
            SecureField("", text: $text[2])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Voucher PIN")
                .accessibilityIdentifier("CTRL-PART-13-PASS")
        }

        // CTRL-PART-14-FAIL → BB40121 Fail
        testCase("14  Secure field, different name") {
            Text("Voucher PIN")
            SecureField("", text: $text[3])
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Secret number")
                .accessibilityIdentifier("CTRL-PART-14-FAIL")
        }
    }

    // MARK: - Cases, part 3

    @ViewBuilder private var cases3: some View {
        // CTRL-PART-15-PASS → BB40051 Validate
        testCase("15  Custom checkbox, name matches") {
            CheckboxView(isOn: $isOn[4], text: "Gift wrap")
                .accessibilityRepresentation {
                    Toggle("Gift wrap", isOn: $isOn[4])
                        .accessibilityIdentifier("CTRL-PART-15-PASS")
                }
        }

        // CTRL-PART-16-FAIL → BB40121 Fail
        testCase("16  Custom checkbox, different name") {
            CheckboxView(isOn: $isOn[5], text: "Gift wrap")
                .accessibilityRepresentation {
                    Toggle("Extra packaging", isOn: $isOn[5])
                        .accessibilityIdentifier("CTRL-PART-16-FAIL")
                }
        }

        // CTRL-PART-17-PASS → BB40051 Validate
        testCase("17  Text area, name matches") {
            Text("Delivery notes")
            TextEditor(text: $text[4])
                .frame(height: 80)
                .border(Color.primary)
                .accessibilityLabel("Delivery notes")
                .accessibilityIdentifier("CTRL-PART-17-PASS")
        }

        // CTRL-PART-18-FAIL → BB40311 Fail
        testCase("18  Text area, visible text not linked") {
            Text("Delivery notes")
            TextEditor(text: $text[5])
                .frame(height: 80)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-PART-18-FAIL")
        }

        // CTRL-PART-19-PASS → BB40051 Validate
        testCase("19  Search field, name matches") {
            HStack {
                MagnifierShape()
                    .stroke(Color.primary, lineWidth: 2)
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)
                TextField("Search products", text: $text[6])
                    .accessibilityAddTraits(.isSearchField)
                    .accessibilityLabel("Search products")
                    .accessibilityIdentifier("CTRL-PART-19-PASS")
            }
            .padding(10)
            .border(Color.primary)
        }

        // CTRL-PART-20-FAIL → BB40121 Fail
        testCase("20  Search field, different name") {
            HStack {
                MagnifierShape()
                    .stroke(Color.primary, lineWidth: 2)
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)
                TextField("Search products", text: $text[7])
                    .accessibilityAddTraits(.isSearchField)
                    .accessibilityLabel("Find items")
                    .accessibilityIdentifier("CTRL-PART-20-FAIL")
            }
            .padding(10)
            .border(Color.primary)
        }

        // CTRL-PART-21-PASS → BB40051 Validate
        testCase("21  Wheel picker, name matches") {
            Text("Meal type")
            Picker("Meal type", selection: $choice[0]) {
                ForEach(1...4, id: \.self) { Text("Choice \($0)").tag($0) }
            }
            .pickerStyle(.wheel)
            .frame(height: 120)
            .accessibilityIdentifier("CTRL-PART-21-PASS")
        }
    }

    // MARK: - Cases, part 4

    @ViewBuilder private var cases4: some View {
        // CTRL-PART-22-FAIL → BB40311 Fail
        testCase("22  Wheel picker, visible text not linked") {
            Text("Meal type")
            Picker("", selection: $choice[1]) {
                ForEach(1...4, id: \.self) { Text("Choice \($0)").tag($0) }
            }
            .pickerStyle(.wheel)
            .frame(height: 120)
            .accessibilityIdentifier("CTRL-PART-22-FAIL")
        }

        // CTRL-PART-23-PASS → BB40051 Validate
        testCase("23  Wheel date picker, name matches") {
            Text("Reminder time")
            DatePicker("Reminder time", selection: $time[0], displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()
                .accessibilityIdentifier("CTRL-PART-23-PASS")
        }

        // CTRL-PART-24-FAIL → BB40121 Fail
        testCase("24  Wheel date picker, different name") {
            Text("Reminder time")
            DatePicker("Clock setting", selection: $time[1], displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()
                .accessibilityIdentifier("CTRL-PART-24-FAIL")
        }

        // CTRL-PART-25-PASS → BB40051 Validate
        testCase("25  Custom dial, name matches") {
            Text("Oven heat")
            DialView(value: $dial[0])
                .accessibilityLabel("Oven heat")
                .accessibilityIdentifier("CTRL-PART-25-PASS")
        }

        // CTRL-PART-26-FAIL → BB40311 Fail
        testCase("26  Custom dial, visible text not linked") {
            Text("Oven heat")
            DialView(value: $dial[1])
                .accessibilityIdentifier("CTRL-PART-26-FAIL")
        }

        // CTRL-PART-27-PASS → BB40051 Validate
        testCase("27  Signature pad, name matches") {
            Text("Sign here")
            SignaturePad()
                .accessibilityLabel("Sign here")
                .accessibilityIdentifier("CTRL-PART-27-PASS")
        }

        // CTRL-PART-28-FAIL → BB40121 Fail
        testCase("28  Signature pad, different name") {
            Text("Sign here")
            SignaturePad()
                .accessibilityLabel("Drawing area")
                .accessibilityIdentifier("CTRL-PART-28-FAIL")
        }
    }

    // MARK: - Cases, part 5

    @ViewBuilder private var cases5: some View {
        // CTRL-PART-29-PASS → BB40051 Validate
        testCase("29  Multi-line text field, name matches") {
            Text("Special requests")
            TextField("", text: $text[8], axis: .vertical)
                .lineLimit(3...5)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Special requests")
                .accessibilityIdentifier("CTRL-PART-29-PASS")
        }

        // CTRL-PART-30-FAIL → BB40311 Fail
        testCase("30  Multi-line text field, visible text not linked") {
            Text("Special requests")
            TextField("", text: $text[9], axis: .vertical)
                .lineLimit(3...5)
                .padding(10)
                .border(Color.primary)
                .accessibilityIdentifier("CTRL-PART-30-FAIL")
        }

        // CTRL-PART-31-PASS → BB40051 Validate
        testCase("31  Number field, name matches") {
            Text("Guests")
            TextField("", value: $number[0], format: .number)
                .keyboardType(.numbersAndPunctuation)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Guests")
                .accessibilityIdentifier("CTRL-PART-31-PASS")
        }

        // CTRL-PART-32-FAIL → BB40121 Fail
        testCase("32  Number field, different name") {
            Text("Guests")
            TextField("", value: $number[1], format: .number)
                .keyboardType(.numbersAndPunctuation)
                .padding(10)
                .border(Color.primary)
                .accessibilityLabel("Amount")
                .accessibilityIdentifier("CTRL-PART-32-FAIL")
        }

        // CTRL-PART-33-PASS → BB40051 Validate
        testCase("33  Custom drag slider, name matches") {
            Text("Contrast")
            CapsuleSliderView(value: $level[4])
                .accessibilityRepresentation {
                    Slider(value: $level[4])
                        .accessibilityLabel("Contrast")
                        .accessibilityIdentifier("CTRL-PART-33-PASS")
                }
        }

        // CTRL-PART-34-FAIL → BB40311 Fail
        testCase("34  Custom drag slider, visible text not linked") {
            Text("Contrast")
            CapsuleSliderView(value: $level[5])
                .accessibilityRepresentation {
                    Slider(value: $level[5])
                        .accessibilityIdentifier("CTRL-PART-34-FAIL")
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
