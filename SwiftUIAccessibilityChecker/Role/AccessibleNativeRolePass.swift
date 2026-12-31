import SwiftUI

/// Demonstrates the most common source of role bugs in practice: a
/// developer recreates a native control's LOOK from scratch (for custom
/// styling) and, in doing so, silently drops the ROLE and VALUE that the
/// native control gave them for free. Every scenario here pairs a native
/// SwiftUI control (which gets the correct accessibility role
/// automatically, no extra code) against a hand-built visual clone in
/// AccessibleNativeRolePartial/Fail.
struct AccessibleNativeRolePass: View {

    @State private var notificationsOn = false
    @State private var volume: Double = 0.5
    @State private var quantity = 1
    @State private var selectedColorOption = "Blue"
    @State private var agreedToTerms = false

    private let colorOptions = ["Red", "Green", "Blue"]

    var body: some View {
        NavigationStack {
            Form {
                // MARK: Toggle — native
                Section("Toggle") {
                    Toggle(isOn: $notificationsOn) {
                        Text("Enable Notifications")
                    }
                        .srcLine()
                    // No accessibility modifiers needed: SwiftUI's Toggle
                    // ships with the correct role and an accessibilityValue
                    // of "On"/"Off" automatically synced to $notificationsOn.
                }

                // MARK: Slider — native
                Section("Slider") {
                    Slider(value: $volume, in: 0...1) {
                        Text("Volume")
                    }
                        .srcLine()
                    // Automatically adjustable — VoiceOver swipe up/down
                    // changes the value, and accessibilityValue updates
                    // itself as the user drags, with zero extra code.
                }

                // MARK: Stepper — native
                Section("Stepper") {
                    Stepper(value: $quantity, in: 1...10) {
                        Text("Quantity: \(quantity)")
                    }
                        .srcLine()
                    // Automatically exposes increment/decrement actions
                    // and announces the current quantity after each change.
                }

                // MARK: Segmented Picker — native
                Section("Segmented Picker") {
                    Picker("Favorite color", selection: $selectedColorOption) {
                        ForEach(colorOptions, id: \.self) { option in
                            Text(option).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                        .srcLine()
                    // Each segment automatically gets button + selected
                    // traits from SwiftUI — no manual trait wiring needed.
                }

                // MARK: Checkbox-style Toggle — native
                Section("Checkbox-style Toggle") {
                    Toggle(isOn: $agreedToTerms) {
                        Text("I agree to the Terms of Service")
                    }
                    .toggleStyle(.switch)
                        .srcLine()
                    // iOS has no native "checkbox" control — Toggle in
                    // .switch style is the semantically correct native
                    // equivalent, and still gets a free, correct role/value.
                }

                ControlRoleRows()
            }
            .navigationTitle("Native Controls")
        }
    }
}

// MARK: - BB40281 and BB40282

/// BB40281 and BB40282: interactive elements with the right role.
///
/// Rows 1 to 46 are the elements from the Fail and Partial screens, with the
/// role that matches what they do. Native controls get it from iOS.
/// Rows 47 to 59 are correct code that only looks like the problem.
/// No row must get BB40281 or BB40282 as a Fail. A Validate result only asks
/// a person to check the role.
private struct ControlRoleRows: View {

    @Environment(\.openURL) private var openURL
    @State private var actionCount = 0
    @State private var chosenSeat = "Window seat"
    @State private var chosenColor = "Orange"
    @State private var isDark = false
    @State private var isGift = true
    @State private var isExpress = false
    @State private var areHoursOpen = false
    @State private var isUpdating = false
    @State private var areDetailsOpen = false
    @State private var isLarge = false
    @State private var isMuted = false
    @State private var isCalling = false
    @State private var isRemembered = false
    @State private var isPayingByCard = true
    @State private var isLocating = false
    @State private var isPaymentOpen = false
    @State private var isSmall = false
    @State private var bass = 3
    @State private var hotelRating = 3
    @State private var guests = 2
    @State private var photo = 1
    @State private var treble = 3
    @State private var ownRating = 3
    @State private var rooms = 1
    @State private var offer = 1
    @State private var voice = 3
    @State private var signature: [CGPoint] = []
    @State private var postalCode = ""
    @State private var orderSearch = ""
    @State private var deliveryDate = Date()
    @State private var wallColor = Color.teal

    private let linkColor = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    })

    var body: some View {
        wrongRoleRows
        missingRoleRows
        lookalikeRows
    }

    // MARK: Elements with a role

    @ViewBuilder private var wrongRoleRows: some View {
        Section {
            ControlTitle("Elements with a role")
            Text("Actions done here: \(actionCount)")
        }
        .onChange(of: actionCount) {
            AccessibilityNotification.Announcement("Actions done here: \(actionCount)").post()
        }

        // 1. Expect no result. Text link.
        Section {
            ControlCaption("1. Text link: expect no result")
            Text("Read the shipping guide")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "https://www.example.com/shipping-guide")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 2. Expect no result. Image link.
        Section {
            ControlCaption("2. Image link: expect no result")
            Image(systemName: "storefront")
                .iconSize()
                .onTapGesture { openURL(URL(string: "https://www.example.com/store")!) }
                .accessibilityLabel("Example Store website")
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 3. Expect no result. Card that opens a web page.
        Section {
            ControlCaption("3. Card that opens a web page: expect no result")
            PictureCard(title: "Lisbon travel guide", detail: "12 pages", symbol: "book")
                .onTapGesture { openURL(URL(string: "https://www.example.com/lisbon")!) }
                .accessibilityElement(children: .combine)
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 4. Expect no result. Drawn slider.
        Section {
            ControlCaption("4. Drawn slider: expect no result")
            DrawnSlider(level: bass)
                .gesture(DragGesture(minimumDistance: 0).onChanged { bass = DrawnSlider.level(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Bass level")
                .accessibilityValue("\(bass) of 10")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    bass = adjusted(bass, direction, in: 0...10)
                }
        }

        // 5. Expect no result. Star rating.
        Section {
            ControlCaption("5. Star rating: expect no result")
            StarRating(stars: hotelRating)
                .gesture(DragGesture(minimumDistance: 0).onChanged { hotelRating = StarRating.stars(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Hotel rating")
                .accessibilityValue("\(hotelRating) of 5")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    hotelRating = adjusted(hotelRating, direction, in: 1...5)
                }
        }

        // 6. Expect no result. Drawn stepper.
        Section {
            ControlCaption("6. Drawn stepper: expect no result")
            DrawnStepper(count: guests)
                .onTapGesture { location in guests = DrawnStepper.count(guests, after: location) }
                .accessibilityElement()
                .accessibilityLabel("Number of guests")
                .accessibilityValue("\(guests)")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    guests = adjusted(guests, direction, in: 1...10)
                }
        }

        // 7. Expect no result. Drawn page dots.
        Section {
            ControlCaption("7. Drawn page dots: expect no result")
            PageDots(page: photo)
                .gesture(DragGesture().onEnded { photo = PageDots.page(photo, after: $0.translation) })
                .accessibilityElement()
                .accessibilityLabel("Photo")
                .accessibilityValue("\(photo) of 5")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    photo = adjusted(photo, direction, in: 1...5)
                }
        }

        // 8. Expect no result. Drawn switch.
        Section {
            ControlCaption("8. Drawn switch: expect no result")
            DrawnSwitch(isOn: isDark)
                .onTapGesture { isDark.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Dark mode")
                .accessibilityValue(isDark ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(.isToggle)
        }

        // 9. Expect no result. Drawn checkbox.
        Section {
            ControlCaption("9. Drawn checkbox: expect no result")
            DrawnCheckbox(isOn: isGift)
                .onTapGesture { isGift.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Gift wrap")
                .accessibilityValue(isGift ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 10. Expect no result. Drawn radio button.
        Section {
            ControlCaption("10. Drawn radio button: expect no result")
            DrawnRadioButton(isOn: isExpress)
                .onTapGesture { isExpress.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Express delivery")
                .accessibilityValue(isExpress ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 11. Expect no result. Own view.
        Section {
            ControlCaption("11. Own view: expect no result")
            IconBadge(symbol: "heart")
                .onTapGesture { actionCount += 1 }
                .accessibilityElement()
                .accessibilityLabel("Favorite")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 12. Expect no result. Search icon.
        Section {
            ControlCaption("12. Search icon: expect no result")
            Image(systemName: "magnifyingglass")
                .iconSize()
                .onTapGesture { actionCount += 1 }
                .accessibilityLabel("Search the store")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 13. Expect no result. Search box that opens a page.
        Section {
            ControlCaption("13. Search box that opens a page: expect no result")
            HStack {
                Image(systemName: "magnifyingglass")
                    .accessibilityHidden(true)
                Text("Where do you want to go?")
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .accessibilityElement(children: .combine)
            .srcLine()
            .accessibilityAddTraits(.isButton)
        }

        // 14. Expect no result. Header that expands.
        Section {
            ControlCaption("14. Header that expands: expect no result")
            HStack {
                Text("Opening hours")
                Spacer()
                Image(systemName: areHoursOpen ? "chevron.up" : "chevron.down")
                    .accessibilityHidden(true)
            }
            .contentShape(Rectangle())
            .onTapGesture { areHoursOpen.toggle() }
            .accessibilityElement(children: .combine)
            .accessibilityValue(areHoursOpen ? "Expanded" : "Collapsed")
            .srcLine()
            .accessibilityAddTraits(.isButton)
        }

        // 15. Expect no result. Drop-down box.
        Section {
            ControlCaption("15. Drop-down box: expect no result")
            HStack {
                Text("Country: India")
                Spacer()
                Image(systemName: "chevron.up.chevron.down")
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .accessibilityElement()
            .accessibilityLabel("Country")
            .accessibilityValue("India")
            .srcLine()
            .accessibilityAddTraits(.isButton)
        }

        // 16. Expect no result. Color swatch.
        Section {
            ControlCaption("16. Color swatch: expect no result")
            Circle()
                .fill(.orange)
                .frame(width: 44, height: 44)
                .onTapGesture { chosenColor = "Orange" }
                .accessibilityElement()
                .accessibilityLabel("Orange")
                .srcLine()
                .accessibilityAddTraits(chosenColor == "Orange" ? [.isButton, .isSelected] : .isButton)
        }

        // 17. Expect no result. Native toggle.
        Section {
            ControlCaption("17. Native toggle: expect no result")
            Toggle("Automatic updates", isOn: $isUpdating)
                .srcLine()
        }

        // 18. Expect no result. Native menu.
        Section {
            ControlCaption("18. Native menu: expect no result")
            Menu("Sort order") {
                Button("Lowest price first") { actionCount += 1 }
            }
                .srcLine()
        }

        // 19. Expect no result. Native disclosure group.
        Section {
            ControlCaption("19. Native disclosure group: expect no result")
            DisclosureGroup("Delivery details", isExpanded: $areDetailsOpen) {
                Text("Arrives on Friday")
            }
                .srcLine()
        }

        // 20. Expect no result. Native button.
        Section {
            ControlCaption("20. Native button: expect no result")
            Button("Save draft") { actionCount += 1 }
                .srcLine()
        }

        // 21. Expect no result. Rows from a loop.
        Section {
            ControlCaption("21. Rows from a loop: expect no result")
            ForEach(["Window seat", "Middle seat"], id: \.self) { seat in
                HStack {
                    Image(systemName: "chair")
                        .accessibilityHidden(true)
                    Text(seat)
                }
                .contentShape(Rectangle())
                .onTapGesture { chosenSeat = seat }
                .accessibilityElement(children: .combine)
                .srcLine()
                .accessibilityAddTraits(chosenSeat == seat ? [.isButton, .isSelected] : .isButton)
            }
        }

        // 22. Expect no result. Picture in a grid.
        Section {
            ControlCaption("22. Picture in a grid: expect no result")
            Grid {
                GridRow {
                    Image(systemName: "tshirt")
                        .iconSize()
                        .onTapGesture { isLarge.toggle() }
                        .accessibilityLabel("Large size")
                        .srcLine()
                        .accessibilityAddTraits(.isButton)
                }
            }
        }

        // 23. Expect no result. Native link.
        Section {
            ControlCaption("23. Native link: expect no result")
            Link("Open the help page", destination: URL(string: "https://www.example.com/help")!)
                .srcLine()
        }
    }

    // MARK: More elements with a role

    @ViewBuilder private var missingRoleRows: some View {
        Section {
            ControlTitle("More elements with a role")
        }

        // 24. Expect no result. Icon with a tap.
        Section {
            ControlCaption("24. Icon with a tap: expect no result")
            Image(systemName: "square.and.arrow.up")
                .iconSize()
                .onTapGesture { actionCount += 1 }
                .accessibilityLabel("Share")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 25. Expect no result. Icon with a long press.
        Section {
            ControlCaption("25. Icon with a long press: expect no result")
            Image(systemName: "mic")
                .iconSize()
                .onLongPressGesture { actionCount += 1 }
                .accessibilityLabel("Record a voice note")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 26. Expect no result. Image that opens a web page.
        Section {
            ControlCaption("26. Image that opens a web page: expect no result")
            Image(systemName: "bag")
                .iconSize()
                .onTapGesture { openURL(URL(string: "https://www.example.com/partner")!) }
                .accessibilityLabel("Partner store website")
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 27. Expect no result. Product card with a picture.
        Section {
            ControlCaption("27. Product card with a picture: expect no result")
            PictureCard(title: "Blue backpack", detail: "40 dollars", symbol: "backpack")
                .onTapGesture { actionCount += 1 }
                .accessibilityElement(children: .combine)
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 28. Expect no result. Own view.
        Section {
            ControlCaption("28. Own view: expect no result")
            IconBadge(symbol: "speaker.slash")
                .onTapGesture { isMuted.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Mute")
                .srcLine()
                .accessibilityValue(isMuted ? "On" : "Off")
                .accessibilityAddTraits(.isButton)
        }

        // 29. Expect no result. Drawn switch.
        Section {
            ControlCaption("29. Drawn switch: expect no result")
            DrawnSwitch(isOn: isCalling)
                .onTapGesture { isCalling.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Wi-Fi calling")
                .accessibilityValue(isCalling ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(.isToggle)
        }

        // 30. Expect no result. Drawn checkbox.
        Section {
            ControlCaption("30. Drawn checkbox: expect no result")
            DrawnCheckbox(isOn: isRemembered)
                .onTapGesture { isRemembered.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Remember this card")
                .accessibilityValue(isRemembered ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 31. Expect no result. Drawn radio button.
        Section {
            ControlCaption("31. Drawn radio button: expect no result")
            DrawnRadioButton(isOn: isPayingByCard)
                .onTapGesture { isPayingByCard.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Pay by card")
                .accessibilityValue(isPayingByCard ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(isPayingByCard ? [.isButton, .isSelected] : .isButton)
        }

        // 32. Expect no result. Drawn slider.
        Section {
            ControlCaption("32. Drawn slider: expect no result")
            DrawnSlider(level: treble)
                .gesture(DragGesture(minimumDistance: 0).onChanged { treble = DrawnSlider.level(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Treble level")
                .accessibilityValue("\(treble) of 10")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    treble = adjusted(treble, direction, in: 0...10)
                }
        }

        // 33. Expect no result. Star rating.
        Section {
            ControlCaption("33. Star rating: expect no result")
            StarRating(stars: ownRating)
                .gesture(DragGesture(minimumDistance: 0).onChanged { ownRating = StarRating.stars(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Your rating")
                .accessibilityValue("\(ownRating) of 5")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    ownRating = adjusted(ownRating, direction, in: 1...5)
                }
        }

        // 34. Expect no result. Drawn stepper.
        Section {
            ControlCaption("34. Drawn stepper: expect no result")
            DrawnStepper(count: rooms)
                .onTapGesture { location in rooms = DrawnStepper.count(rooms, after: location) }
                .accessibilityElement()
                .accessibilityLabel("Number of rooms")
                .accessibilityValue("\(rooms)")
                .srcLine()
                .accessibilityAdjustableAction { direction in
                    rooms = adjusted(rooms, direction, in: 1...10)
                }
        }

        // 35. Expect no result. Drawn page dots.
        Section {
            ControlCaption("35. Drawn page dots: expect no result")
            PageDots(page: offer)
                .gesture(DragGesture().onEnded { offer = PageDots.page(offer, after: $0.translation) })
                .accessibilityElement()
                .accessibilityLabel("Offer")
                .accessibilityValue("\(offer) of 5")
                .srcLine()
                .accessibilityAddTraits(.updatesFrequently)
                .accessibilityAdjustableAction { direction in
                    offer = adjusted(offer, direction, in: 1...5)
                }
        }

        // 36. Expect no result. Color swatch.
        Section {
            ControlCaption("36. Color swatch: expect no result")
            Circle()
                .fill(.purple)
                .frame(width: 44, height: 44)
                .onTapGesture { chosenColor = "Purple" }
                .accessibilityElement()
                .accessibilityLabel("Purple")
                .srcLine()
                .accessibilityAddTraits(chosenColor == "Purple" ? [.isButton, .isSelected] : .isButton)
        }

        // 37. Expect no result. Play button on a picture.
        Section {
            ControlCaption("37. Play button on a picture: expect no result")
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(red: 0.16, green: 0.2, blue: 0.3))
                Image(systemName: "play.fill")
                    .foregroundStyle(.white)
            }
            .frame(width: 120, height: 68)
            .onTapGesture { actionCount += 1 }
            .accessibilityElement()
            .accessibilityLabel("Play the trailer")
            .srcLine()
            .accessibilityAddTraits([.isButton, .startsMediaSession])
        }

        // 38. Expect no result. Tab with an icon.
        Section {
            ControlCaption("38. Tab with an icon: expect no result")
            VStack {
                Image(systemName: "house.fill")
                Divider()
            }
            .frame(width: 60, height: 44)
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .accessibilityElement()
            .accessibilityLabel("Home")
            .srcLine()
            .accessibilityAddTraits([.isButton, .isSelected])
        }

        // 39. Expect no result. Native button.
        Section {
            ControlCaption("39. Native button: expect no result")
            Button("Save changes") { actionCount += 1 }
                .srcLine()
        }

        // 40. Expect no result. Native icon button.
        Section {
            ControlCaption("40. Native icon button: expect no result")
            Button { actionCount += 1 } label: {
                Image(systemName: "printer")
                    .iconSize()
            }
                .accessibilityLabel("Print")
                .srcLine()
        }

        // 41. Expect no result. Native toggle.
        Section {
            ControlCaption("41. Native toggle: expect no result")
            Toggle("Location", isOn: $isLocating)
                .srcLine()
        }

        // 42. Expect no result. Native menu.
        Section {
            ControlCaption("42. Native menu: expect no result")
            Menu("Export") {
                Button("PDF") { actionCount += 1 }
            }
                .srcLine()
        }

        // 43. Expect no result. Native disclosure group.
        Section {
            ControlCaption("43. Native disclosure group: expect no result")
            DisclosureGroup("Payment details", isExpanded: $isPaymentOpen) {
                Text("Paid by card")
            }
                .srcLine()
        }

        // 44. Expect no result. Rows from a loop.
        Section {
            ControlCaption("44. Rows from a loop: expect no result")
            ForEach(["Aisle seat", "Exit row seat"], id: \.self) { seat in
                HStack {
                    Image(systemName: "chair")
                        .accessibilityHidden(true)
                    Text(seat)
                }
                .contentShape(Rectangle())
                .onTapGesture { chosenSeat = seat }
                .accessibilityElement(children: .combine)
                .srcLine()
                .accessibilityAddTraits(chosenSeat == seat ? [.isButton, .isSelected] : .isButton)
            }
        }

        // 45. Expect no result. Picture in a grid.
        Section {
            ControlCaption("45. Picture in a grid: expect no result")
            Grid {
                GridRow {
                    Image(systemName: "tshirt")
                        .iconSize()
                        .onTapGesture { isSmall.toggle() }
                        .accessibilityLabel("Small size")
                        .srcLine()
                        .accessibilityAddTraits(.isButton)
                }
            }
        }

        // 46. Expect no result. Drawing with a tap.
        Section {
            ControlCaption("46. Drawing with a tap: expect no result")
            Canvas { context, size in
                for bar in 0..<4 {
                    let height = size.height * CGFloat(bar + 1) / 4
                    context.fill(Path(CGRect(x: CGFloat(bar) * 24, y: size.height - height, width: 16, height: height)), with: .color(linkColor))
                }
            }
            .frame(width: 96, height: 60)
            .onTapGesture { actionCount += 1 }
            .accessibilityLabel("Sales chart")
            .srcLine()
            .accessibilityAddTraits(.isButton)
        }
    }

    // MARK: Correct code that only looks like the problem

    @ViewBuilder private var lookalikeRows: some View {
        Section {
            ControlTitle("Correct code that looks like the problem")
        }

        // 47. Expect no result. Picture without an action.
        Section {
            ControlCaption("47. Picture without an action: expect no result")
            Image(systemName: "photo")
                .iconSize()
                .accessibilityLabel("Photo of a lighthouse")
                .srcLine()
        }

        // 48. Expect no result. Drawn slider that VoiceOver reads as a real slider.
        Section {
            ControlCaption("48. Drawn slider that VoiceOver reads as a real slider: expect no result")
            DrawnSlider(level: voice)
                .gesture(DragGesture(minimumDistance: 0).onChanged { voice = DrawnSlider.level(at: $0.location) })
                .srcLine()
                .accessibilityRepresentation {
                    Slider(value: Binding { Double(voice) } set: { voice = Int($0) }, in: 0...10, step: 1) {
                        Text("Voice level")
                    }
                }
        }

        // 49. Expect no result. Icon that gets its role from a modifier.
        Section {
            ControlCaption("49. Icon that gets its role from a modifier: expect no result")
            Image(systemName: "doc.on.doc")
                .iconSize()
                .onTapGesture { actionCount += 1 }
                .accessibilityLabel("Copy the code")
                .srcLine()
                .modifier(ReadsAsButton())
        }

        // 50. Expect no result. Signature area.
        Section {
            ControlCaption("50. Signature area: expect no result")
            // VoiceOver passes each touch on to the area, so that people can sign in it.
            Path { $0.addLines(signature) }
                .stroke(linkColor, lineWidth: 3)
                .frame(height: 80)
                .contentShape(Rectangle())
                .gesture(DragGesture(minimumDistance: 0).onChanged { signature.append($0.location) })
                .accessibilityElement()
                .accessibilityLabel("Signature")
                .srcLine()
                .accessibilityAddTraits(.allowsDirectInteraction)
        }

        // 51. Expect no result. Native button that is also a heading.
        Section {
            ControlCaption("51. Native button that is also a heading: expect no result")
            Button("Order details") { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isHeader)
        }

        // 52. Expect no result. Native button that is selected.
        Section {
            ControlCaption("52. Native button that is selected: expect no result")
            Button("Map view") { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isSelected)
        }

        // 53. Expect no result. Native button that is turned off.
        Section {
            ControlCaption("53. Native button that is turned off: expect no result")
            Button("Continue") { actionCount += 1 }
                .srcLine()
                .disabled(true)
        }

        // 54. Expect no result. Real text field.
        Section {
            ControlCaption("54. Real text field: expect no result")
            TextField("Postal code", text: $postalCode)
                .srcLine()
        }

        // 55. Expect no result. Real search field.
        Section {
            ControlCaption("55. Real search field: expect no result")
            TextField("Search orders", text: $orderSearch)
                .srcLine()
                .accessibilityAddTraits(.isSearchField)
        }

        // 56. Expect no result. Real date picker.
        Section {
            ControlCaption("56. Real date picker: expect no result")
            DatePicker("Delivery date", selection: $deliveryDate, displayedComponents: .date)
                .srcLine()
        }

        // 57. Expect no result. Real color picker.
        Section {
            ControlCaption("57. Real color picker: expect no result")
            ColorPicker("Wall color", selection: $wallColor)
                .srcLine()
        }

        // 58. Expect no result. Tappable card with a real button in it.
        Section {
            ControlCaption("58. Tappable card with a real button in it: expect no result")
            // The button does the same as a tap on the card.
            VStack(alignment: .leading) {
                PictureCard(title: "Weekend trip", detail: "2 nights", symbol: "bed.double")
                Button("Change the trip") { actionCount += 1 }
                    .buttonStyle(.borderless)
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .srcLine()
        }

        // 59. Expect no result. Icon with a VoiceOver action.
        Section {
            ControlCaption("59. Icon with a VoiceOver action: expect no result")
            // iOS adds the button role to an element with an accessibilityAction.
            Image(systemName: "camera")
                .iconSize()
                .onTapGesture { actionCount += 1 }
                .accessibilityLabel("Take a photo")
                .srcLine()
                .accessibilityAction { actionCount += 1 }
        }
    }

    private func adjusted(_ value: Int, _ direction: AccessibilityAdjustmentDirection, in range: ClosedRange<Int>) -> Int {
        switch direction {
        case .increment: return min(value + 1, range.upperBound)
        case .decrement: return max(value - 1, range.lowerBound)
        @unknown default: return value
        }
    }
}

/// Says what to expect from the sample below it.
private struct ControlCaption: View {
    let caption: String

    init(_ caption: String) { self.caption = caption }

    var body: some View {
        Text(caption)
            .font(.footnote)
    }
}

private struct ControlTitle: View {
    let title: String

    init(_ title: String) { self.title = title }

    var body: some View {
        Text(title)
            .font(.title2)
            .accessibilityAddTraits(.isHeader)
    }
}

private extension View {
    /// Large enough for a finger.
    func iconSize() -> some View {
        frame(width: 44, height: 44)
            .contentShape(Rectangle())
    }
}

/// The modifier that the app uses for its own buttons.
private struct ReadsAsButton: ViewModifier {
    func body(content: Content) -> some View {
        content.accessibilityAddTraits(.isButton)
    }
}

// MARK: Elements that an app draws itself

private struct IconBadge: View {
    let symbol: String

    var body: some View {
        Image(systemName: symbol)
            .iconSize()
    }
}

private struct PictureCard: View {
    let title: String
    let detail: String
    let symbol: String

    var body: some View {
        HStack {
            Image(systemName: symbol)
                .accessibilityHidden(true)
            VStack(alignment: .leading) {
                Text(title)
                Text(detail)
            }
        }
        .contentShape(Rectangle())
    }
}

private struct DrawnSwitch: View {
    let isOn: Bool

    var body: some View {
        Capsule()
            .fill(isOn ? Color.green : Color(.systemGray4))
            .overlay(alignment: isOn ? .trailing : .leading) {
                Circle()
                    .fill(.white)
                    .padding(3)
            }
            .frame(width: 66, height: 44)
    }
}

private struct DrawnCheckbox: View {
    let isOn: Bool

    var body: some View {
        RoundedRectangle(cornerRadius: 6)
            .strokeBorder(Color.primary, lineWidth: 2)
            .overlay {
                if isOn {
                    Image(systemName: "checkmark")
                }
            }
            .iconSize()
    }
}

private struct DrawnRadioButton: View {
    let isOn: Bool

    var body: some View {
        Circle()
            .strokeBorder(Color.primary, lineWidth: isOn ? 12 : 2)
            .iconSize()
    }
}

private struct DrawnSlider: View {
    let level: Int

    var body: some View {
        Capsule()
            .fill(Color(.systemGray4))
            .overlay(alignment: .leading) {
                Capsule()
                    .fill(Color.accentColor)
                    .padding(.trailing, CGFloat(10 - level) * 20)
            }
            .padding(.vertical, 18)
            .frame(width: 200, height: 44)
            .contentShape(Rectangle())
    }

    static func level(at location: CGPoint) -> Int { min(max(Int((location.x / 20).rounded()), 0), 10) }
}

private struct StarRating: View {
    let stars: Int

    var body: some View {
        HStack(spacing: 0) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: star <= stars ? "star.fill" : "star")
                    .frame(width: 44, height: 44)
            }
        }
        .contentShape(Rectangle())
    }

    static func stars(at location: CGPoint) -> Int { min(max(Int(location.x / 44) + 1, 1), 5) }
}

private struct PageDots: View {
    let page: Int

    var body: some View {
        HStack {
            ForEach(1...5, id: \.self) { dot in
                Image(systemName: dot == page ? "circle.fill" : "circle")
            }
        }
        .frame(height: 44)
        .contentShape(Rectangle())
    }

    static func page(_ page: Int, after movement: CGSize) -> Int { min(max(page + (movement.width < 0 ? 1 : -1), 1), 5) }
}

private struct DrawnStepper: View {
    let count: Int

    var body: some View {
        HStack(spacing: 0) {
            Image(systemName: "minus")
                .frame(width: 44, height: 44)
            Text("\(count)")
                .frame(width: 44, height: 44)
            Image(systemName: "plus")
                .frame(width: 44, height: 44)
        }
        .background(Color(.systemGray5), in: Capsule())
        .contentShape(Rectangle())
    }

    static func count(_ count: Int, after tap: CGPoint) -> Int { min(max(count + (tap.x < 66 ? -1 : 1), 1), 10) }
}

#Preview {
    AccessibleNativeRolePass()
}
