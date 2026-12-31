import SwiftUI

/// Partial tier: every native control from AccessibleNativeRolePass is
/// replaced with a hand-drawn visual clone (built for custom styling
/// designers often want). Each clone gets SOME accessibility wiring — a
/// label, a button trait — but the piece that requires the developer to
/// manually re-derive what the native control gave for free (a live
/// value, a selected state, an adjustable action) is missing or stale.
/// The result LOOKS accessible in code review but is functionally broken
/// for VoiceOver users in a specific, easy-to-miss way.
struct AccessibleNativeRolePartial: View {

    @State private var notificationsOn = false
    @State private var volume: Double = 0.5
    @State private var quantity = 1
    @State private var selectedColorOption = "Blue"
    @State private var agreedToTerms = false

    private let colorOptions = ["Red", "Green", "Blue"]

    var body: some View {
        NavigationStack {
            Form {
                // MARK: Custom switch — value never syncs
                Section("Toggle") {
                    ZStack(alignment: notificationsOn ? .trailing : .leading) {
                        Capsule()
                            .fill(notificationsOn ? Color.green : Color(.systemGray4))
                            .frame(width: 51, height: 31)
                        Circle()
                            .fill(.white)
                            .frame(width: 27, height: 27)
                            .padding(2)
                            .shadow(radius: 1)
                    }
                    .onTapGesture { notificationsOn.toggle() }
                    .accessibilityElement()
                    .accessibilityLabel("Enable Notifications")
                    .accessibilityAddTraits(.isButton)
                        .srcLine()
                    // Bug: hardcoded instead of reading notificationsOn —
                    // VoiceOver always announces "Off" no matter what the
                    // switch visually shows.
                    .accessibilityValue("Off")
                }

                // MARK: Custom slider — not adjustable
                Section("Slider") {
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Capsule().fill(Color(.systemGray4)).frame(height: 4)
                            Capsule().fill(Color.accentColor)
                                .frame(width: geometry.size.width * volume, height: 4)
                            Circle().fill(.white).shadow(radius: 1)
                                .frame(width: 20, height: 20)
                                .offset(x: geometry.size.width * volume - 10)
                        }
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 0).onChanged { value in
                                volume = min(max(value.location.x / geometry.size.width, 0), 1)
                            }
                        )
                    }
                    .frame(height: 20)
                    .accessibilityElement()
                    .accessibilityLabel("Volume")
                    .accessibilityValue("\(Int(volume * 100)) percent")
                        .srcLine()
                    // Bug: no .accessibilityAdjustableAction — VoiceOver
                    // reports the current value but swiping up/down to
                    // change it does nothing. The drag gesture that
                    // sighted users rely on is unreachable under VoiceOver.
                }

                // MARK: Custom stepper — buttons work, count is silent
                Section("Stepper") {
                    HStack(spacing: 20) {
                        Text("−")
                            .font(.title2)
                            .frame(width: 36, height: 36)
                            .background(Color(.systemGray5))
                            .clipShape(Circle())
                            .onTapGesture { quantity = max(quantity - 1, 1) }
                            .accessibilityAddTraits(.isButton)
                            .accessibilityLabel("Decrease quantity")

                        Text("\(quantity)")

                        Text("+")
                            .font(.title2)
                            .frame(width: 36, height: 36)
                            .background(Color(.systemGray5))
                            .clipShape(Circle())
                            .onTapGesture { quantity = min(quantity + 1, 10) }
                            .accessibilityAddTraits(.isButton)
                            .accessibilityLabel("Increase quantity")
                    }
                        .srcLine()
                    // Bug: the two buttons work and are individually
                    // labeled, but the current quantity Text in the middle
                    // has no accessibilityValue tying it to either button —
                    // a VoiceOver user has to manually swipe to a third,
                    // disconnected element to hear the count at all.
                }

                // MARK: Custom segmented control — selection is invisible
                Section("Segmented Picker") {
                    HStack(spacing: 0) {
                        ForEach(colorOptions, id: \.self) { option in
                            Text(option)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 6)
                                .background(selectedColorOption == option ? Color.accentColor.opacity(0.2) : .clear)
                                .onTapGesture { selectedColorOption = option }
                                .accessibilityAddTraits(.isButton)
                            // Bug: no .isSelected — every segment reads as
                            // just "button", so a VoiceOver user can't tell
                            // which color is currently chosen.
                        }
                    }
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color(.systemGray4)))
                        .srcLine()
                }

                // MARK: Custom checkbox — button but no state
                Section("Checkbox-style Toggle") {
                    HStack {
                        Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
                        Text("I agree to the Terms of Service")
                    }
                    .onTapGesture { agreedToTerms.toggle() }
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                        .srcLine()
                    // Bug: no accessibilityValue at all — VoiceOver knows
                    // this is tappable but never announces agreed/not
                    // agreed, unlike the native Toggle which always does.
                }

                ControlRoleRows()
            }
            .navigationTitle("Native Controls (Partial)")
        }
    }
}

// MARK: - BB40281 and BB40282

/// BB40281: an interactive element tells VoiceOver the wrong role.
/// BB40282: an interactive element has no role.
///
/// Rows 1 to 23 have a role that doesn't match what they do, such as a
/// slider with the button role.
/// Rows 24 to 46 have a name, but no role that says that people can use them.
/// The code also gives a hint, a state, or a part of the role, but that
/// doesn't tell VoiceOver what the element is.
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
    @State private var signedInName: String?

    private let linkColor = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    })

    var body: some View {
        wrongRoleRows
        missingRoleRows
    }

    // MARK: Elements with the wrong role

    @ViewBuilder private var wrongRoleRows: some View {
        Section {
            ControlTitle("Elements with the wrong role")
            Text("Actions done here: \(actionCount)")
        }
        .onChange(of: actionCount) {
            AccessibilityNotification.Announcement("Actions done here: \(actionCount)").post()
        }

        // 1. Expect BB40281. Text link with the button role.
        Section {
            ControlCaption("1. Text link with the button role: expect BB40281")
            Text("Read the shipping guide")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "https://www.example.com/shipping-guide")!) }
                .srcLine()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Opens in Safari")
        }

        // 2. Expect BB40281. Image link with the button role.
        Section {
            ControlCaption("2. Image link with the button role: expect BB40281")
            Image(systemName: "storefront")
                .iconSize()
                .onTapGesture { openURL(URL(string: "https://www.example.com/store")!) }
                .accessibilityLabel("Example Store website")
                .srcLine()
                // The next lines replace the right role.
                .accessibilityAddTraits(.isLink)
                .accessibilityRemoveTraits(.isLink)
                .accessibilityAddTraits(.isButton)
        }

        // 3. Expect BB40281. Card that opens a web page, with the button role.
        Section {
            ControlCaption("3. Card that opens a web page, with the button role: expect BB40281")
            PictureCard(title: "Lisbon travel guide", detail: "12 pages", symbol: "book")
                .onTapGesture { openURL(URL(string: "https://www.example.com/lisbon")!) }
                .accessibilityElement(children: .combine)
                .srcLine()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Opens in Safari")
        }

        // 4. Expect BB40281. Drawn slider with the button role.
        Section {
            ControlCaption("4. Drawn slider with the button role: expect BB40281")
            DrawnSlider(level: bass)
                .gesture(DragGesture(minimumDistance: 0).onChanged { bass = DrawnSlider.level(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Bass level")
                .accessibilityValue("\(bass) of 10")
                .srcLine()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Swipe up or down to change the bass")
        }

        // 5. Expect BB40281. Star rating with the button role.
        Section {
            ControlCaption("5. Star rating with the button role: expect BB40281")
            StarRating(stars: hotelRating)
                .gesture(DragGesture(minimumDistance: 0).onChanged { hotelRating = StarRating.stars(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Hotel rating")
                .accessibilityValue("\(hotelRating) of 5")
                .srcLine()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Swipe up or down to change the rating")
        }

        // 6. Expect BB40281. Drawn stepper with the button role.
        Section {
            ControlCaption("6. Drawn stepper with the button role: expect BB40281")
            DrawnStepper(count: guests)
                .onTapGesture { location in guests = DrawnStepper.count(guests, after: location) }
                .accessibilityElement()
                .accessibilityLabel("Number of guests")
                .accessibilityValue("\(guests)")
                .srcLine()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Changes the number of guests")
        }

        // 7. Expect BB40281. Drawn page dots with the button role.
        Section {
            ControlCaption("7. Drawn page dots with the button role: expect BB40281")
            PageDots(page: photo)
                .gesture(DragGesture().onEnded { photo = PageDots.page(photo, after: $0.translation) })
                .accessibilityElement()
                .accessibilityLabel("Photo")
                .accessibilityValue("\(photo) of 5")
                .srcLine()
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Swipe up or down to change the photo")
        }

        // 8. Expect BB40281. Drawn switch with the link role.
        Section {
            ControlCaption("8. Drawn switch with the link role: expect BB40281")
            DrawnSwitch(isOn: isDark)
                .onTapGesture { isDark.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Dark mode")
                .accessibilityValue(isDark ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(.isLink)
                .accessibilityHint("Changes the colors of the app")
        }

        // 9. Expect BB40281. Drawn checkbox with the link role.
        Section {
            ControlCaption("9. Drawn checkbox with the link role: expect BB40281")
            DrawnCheckbox(isOn: isGift)
                .onTapGesture { isGift.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Gift wrap")
                .accessibilityValue(isGift ? "On" : "Off")
                .srcLine()
                .accessibilityAddTraits(isGift ? [.isLink, .isSelected] : .isLink)
        }

        // 10. Expect BB40281. Drawn radio button with the link role.
        Section {
            ControlCaption("10. Drawn radio button with the link role: expect BB40281")
            DrawnRadioButton(isOn: isExpress)
                .onTapGesture { isExpress.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Express delivery")
                .accessibilityValue(isExpress ? "On" : "Off")
                .srcLine()
                // Nobody is signed in, so the role is wrong.
                .accessibilityAddTraits(signedInName == nil ? .isLink : .isButton)
        }

        // 11. Expect BB40281. Own view with the link role.
        Section {
            ControlCaption("11. Own view with the link role: expect BB40281")
            IconBadge(symbol: "heart")
                .onTapGesture { actionCount += 1 }
                .accessibilityElement()
                .accessibilityLabel("Favorite")
                .srcLine()
                .accessibilityAddTraits(.isLink)
                .accessibilityHint("Adds this item to your favorites")
        }

        // 12. Expect BB40281. Search icon with the search field role.
        Section {
            ControlCaption("12. Search icon with the search field role: expect BB40281")
            Image(systemName: "magnifyingglass")
                .iconSize()
                .onTapGesture { actionCount += 1 }
                .accessibilityLabel("Search the store")
                .srcLine()
                .accessibilityAddTraits(.isSearchField)
                .accessibilityHint("Opens the search page")
        }

        // 13. Expect BB40281. Search box that opens a page, with the search field role.
        Section {
            ControlCaption("13. Search box that opens a page, with the search field role: expect BB40281")
            HStack {
                Image(systemName: "magnifyingglass")
                    .accessibilityHidden(true)
                Text("Where do you want to go?")
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .accessibilityElement(children: .combine)
            .srcLine()
            .accessibilityAddTraits(.isSearchField)
            .accessibilityHint("Opens the search page")
        }

        // 14. Expect BB40281. Header that expands, with the link role.
        Section {
            ControlCaption("14. Header that expands, with the link role: expect BB40281")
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
            .accessibilityAddTraits(.isLink)
            .accessibilityHint("Shows the opening hours on this screen")
        }

        // 15. Expect BB40281. Drop-down box with the link role.
        Section {
            ControlCaption("15. Drop-down box with the link role: expect BB40281")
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
            .accessibilityAddTraits(.isLink)
            .accessibilityHint("Shows a list of countries")
        }

        // 16. Expect BB40281. Color swatch with the link role.
        Section {
            ControlCaption("16. Color swatch with the link role: expect BB40281")
            Circle()
                .fill(.orange)
                .frame(width: 44, height: 44)
                .onTapGesture { chosenColor = "Orange" }
                .accessibilityElement()
                .accessibilityLabel("Orange")
                .srcLine()
                .accessibilityAddTraits(chosenColor == "Orange" ? [.isLink, .isSelected] : .isLink)
        }

        // 17. Expect BB40281. Native toggle with the link role.
        Section {
            ControlCaption("17. Native toggle with the link role: expect BB40281")
            Toggle("Automatic updates", isOn: $isUpdating)
                .srcLine()
                // VoiceOver says that this is a switch and a link.
                .accessibilityAddTraits(.isLink)
        }

        // 18. Expect BB40281. Native menu with the link role.
        Section {
            ControlCaption("18. Native menu with the link role: expect BB40281")
            Menu("Sort order") {
                Button("Lowest price first") { actionCount += 1 }
            }
                .srcLine()
                // VoiceOver says that this is a button and a link.
                .accessibilityAddTraits(.isLink)
        }

        // 19. Expect BB40281. Native disclosure group with the link role.
        Section {
            ControlCaption("19. Native disclosure group with the link role: expect BB40281")
            DisclosureGroup("Delivery details", isExpanded: $areDetailsOpen) {
                Text("Arrives on Friday")
            }
                .srcLine()
                // VoiceOver says that this is a button and a link.
                .accessibilityAddTraits(.isLink)
        }

        // 20. Expect BB40281. Native button with the search field role.
        Section {
            ControlCaption("20. Native button with the search field role: expect BB40281")
            Button("Save draft") { actionCount += 1 }
                .srcLine()
                // VoiceOver says that this is a button and a search field.
                .accessibilityAddTraits(.isSearchField)
        }

        // 21. Expect BB40281. Rows from a loop, with the link role.
        Section {
            ControlCaption("21. Rows from a loop, with the link role: expect BB40281")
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
                .accessibilityAddTraits(chosenSeat == seat ? [.isLink, .isSelected] : .isLink)
            }
        }

        // 22. Expect BB40281. Picture in a grid, with the link role.
        Section {
            ControlCaption("22. Picture in a grid, with the link role: expect BB40281")
            Grid {
                GridRow {
                    Image(systemName: "tshirt")
                        .iconSize()
                        .onTapGesture { isLarge.toggle() }
                        .accessibilityLabel("Large size")
                        .srcLine()
                        .accessibilityAddTraits(.isLink)
                        .accessibilityHint("Selects this size")
                }
            }
        }

        // 23. Expect BB40281. Native link with the button role.
        Section {
            ControlCaption("23. Native link with the button role: expect BB40281")
            Link("Open the help page", destination: URL(string: "https://www.example.com/help")!)
                .srcLine()
                .accessibilityRemoveTraits(.isLink)
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Opens in Safari")
        }
    }

    // MARK: Elements without a role

    @ViewBuilder private var missingRoleRows: some View {
        Section {
            ControlTitle("Elements without a role")
        }

        // 24. Expect BB40282. Icon with a tap.
        Section {
            ControlCaption("24. Icon with a tap: expect BB40282")
            Image(systemName: "square.and.arrow.up")
                .iconSize()
                .onTapGesture { actionCount += 1 }
                .accessibilityLabel("Share")
                .srcLine()
                .accessibilityHint("Sends this page to a friend")
        }

        // 25. Expect BB40282. Icon with a long press.
        Section {
            ControlCaption("25. Icon with a long press: expect BB40282")
            Image(systemName: "mic")
                .iconSize()
                .onLongPressGesture { actionCount += 1 }
                .accessibilityLabel("Record a voice note")
                .srcLine()
                .accessibilityHint("Hold to record")
        }

        // 26. Expect BB40282. Image that opens a web page.
        Section {
            ControlCaption("26. Image that opens a web page: expect BB40282")
            Image(systemName: "bag")
                .iconSize()
                .onTapGesture { openURL(URL(string: "https://www.example.com/partner")!) }
                .accessibilityLabel("Partner store website")
                .srcLine()
                .accessibilityHint("Opens in Safari")
        }

        // 27. Expect BB40282. Product card with a picture.
        Section {
            ControlCaption("27. Product card with a picture: expect BB40282")
            PictureCard(title: "Blue backpack", detail: "40 dollars", symbol: "backpack")
                .onTapGesture { actionCount += 1 }
                .accessibilityElement(children: .combine)
                .srcLine()
                .accessibilityHint("Shows the product")
        }

        // 28. Expect BB40282. Own view.
        Section {
            ControlCaption("28. Own view: expect BB40282")
            IconBadge(symbol: "speaker.slash")
                .onTapGesture { isMuted.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Mute")
                .srcLine()
                .accessibilityValue(isMuted ? "On" : "Off")
        }

        // 29. Expect BB40282. Drawn switch.
        Section {
            ControlCaption("29. Drawn switch: expect BB40282")
            DrawnSwitch(isOn: isCalling)
                .onTapGesture { isCalling.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Wi-Fi calling")
                .accessibilityValue(isCalling ? "On" : "Off")
                .srcLine()
                .accessibilityHint("Makes calls over Wi-Fi")
        }

        // 30. Expect BB40282. Drawn checkbox.
        Section {
            ControlCaption("30. Drawn checkbox: expect BB40282")
            DrawnCheckbox(isOn: isRemembered)
                .onTapGesture { isRemembered.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Remember this card")
                .accessibilityValue(isRemembered ? "On" : "Off")
                .srcLine()
                // Nobody is signed in, so the role is missing.
                .accessibilityAddTraits(signedInName == nil ? [] : .isButton)
        }

        // 31. Expect BB40282. Drawn radio button.
        Section {
            ControlCaption("31. Drawn radio button: expect BB40282")
            DrawnRadioButton(isOn: isPayingByCard)
                .onTapGesture { isPayingByCard.toggle() }
                .accessibilityElement()
                .accessibilityLabel("Pay by card")
                .accessibilityValue(isPayingByCard ? "On" : "Off")
                .srcLine()
                // VoiceOver says that this is selected, but not what it is.
                .accessibilityAddTraits(isPayingByCard ? .isSelected : [])
        }

        // 32. Expect BB40282. Drawn slider.
        Section {
            ControlCaption("32. Drawn slider: expect BB40282")
            DrawnSlider(level: treble)
                .gesture(DragGesture(minimumDistance: 0).onChanged { treble = DrawnSlider.level(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Treble level")
                .accessibilityValue("\(treble) of 10")
                .srcLine()
                .accessibilityHint("Swipe up or down to change the treble")
        }

        // 33. Expect BB40282. Star rating.
        Section {
            ControlCaption("33. Star rating: expect BB40282")
            StarRating(stars: ownRating)
                .gesture(DragGesture(minimumDistance: 0).onChanged { ownRating = StarRating.stars(at: $0.location) })
                .accessibilityElement()
                .accessibilityLabel("Your rating")
                .accessibilityValue("\(ownRating) of 5")
                .srcLine()
                .accessibilityHint("Swipe up or down to change your rating")
        }

        // 34. Expect BB40282. Drawn stepper.
        Section {
            ControlCaption("34. Drawn stepper: expect BB40282")
            DrawnStepper(count: rooms)
                .onTapGesture { location in rooms = DrawnStepper.count(rooms, after: location) }
                .accessibilityElement()
                .accessibilityLabel("Number of rooms")
                .accessibilityValue("\(rooms)")
                .srcLine()
                .accessibilityHint("Changes the number of rooms")
        }

        // 35. Expect BB40282. Drawn page dots.
        Section {
            ControlCaption("35. Drawn page dots: expect BB40282")
            PageDots(page: offer)
                .gesture(DragGesture().onEnded { offer = PageDots.page(offer, after: $0.translation) })
                .accessibilityElement()
                .accessibilityLabel("Offer")
                .accessibilityValue("\(offer) of 5")
                .srcLine()
                .accessibilityAddTraits(.updatesFrequently)
        }

        // 36. Expect BB40282. Color swatch.
        Section {
            ControlCaption("36. Color swatch: expect BB40282")
            Circle()
                .fill(.purple)
                .frame(width: 44, height: 44)
                .onTapGesture { chosenColor = "Purple" }
                .accessibilityElement()
                .accessibilityLabel("Purple")
                .srcLine()
                // VoiceOver says that this is selected, but not that it is a button.
                .accessibilityAddTraits(chosenColor == "Purple" ? .isSelected : [])
        }

        // 37. Expect BB40282. Play button on a picture.
        Section {
            ControlCaption("37. Play button on a picture: expect BB40282")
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
            .accessibilityAddTraits(.startsMediaSession)
        }

        // 38. Expect BB40282. Tab with an icon.
        Section {
            ControlCaption("38. Tab with an icon: expect BB40282")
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
            .accessibilityAddTraits(.isSelected)
        }

        // 39. Expect BB40282. Native button that lost its role.
        Section {
            ControlCaption("39. Native button that lost its role: expect BB40282")
            Button("Save changes") { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isButton)
                // This line takes the role away again.
                .accessibilityRemoveTraits(.isButton)
        }

        // 40. Expect BB40282. Native icon button that lost its role.
        Section {
            ControlCaption("40. Native icon button that lost its role: expect BB40282")
            Button { actionCount += 1 } label: {
                Image(systemName: "printer")
                    .iconSize()
            }
                .accessibilityLabel("Print")
                .srcLine()
                .accessibilityRemoveTraits(.isButton)
                .accessibilityHint("Prints this page")
        }

        // 41. Expect BB40282. Native toggle that lost its role.
        Section {
            ControlCaption("41. Native toggle that lost its role: expect BB40282")
            Toggle("Location", isOn: $isLocating)
                .srcLine()
                .accessibilityRemoveTraits([.isToggle, .isButton])
                .accessibilityHint("Shows shops near you")
        }

        // 42. Expect BB40282. Native menu that lost its role.
        Section {
            ControlCaption("42. Native menu that lost its role: expect BB40282")
            Menu("Export") {
                Button("PDF") { actionCount += 1 }
            }
                .srcLine()
                .accessibilityRemoveTraits(.isButton)
                .accessibilityHint("Shows the file types")
        }

        // 43. Expect BB40282. Native disclosure group that lost its role.
        Section {
            ControlCaption("43. Native disclosure group that lost its role: expect BB40282")
            DisclosureGroup("Payment details", isExpanded: $isPaymentOpen) {
                Text("Paid by card")
            }
                .srcLine()
                .accessibilityRemoveTraits(.isButton)
                .accessibilityHint("Shows how you paid")
        }

        // 44. Expect BB40282. Rows from a loop.
        Section {
            ControlCaption("44. Rows from a loop: expect BB40282")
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
                .accessibilityAddTraits(chosenSeat == seat ? .isSelected : [])
            }
        }

        // 45. Expect BB40282. Picture in a grid.
        Section {
            ControlCaption("45. Picture in a grid: expect BB40282")
            Grid {
                GridRow {
                    Image(systemName: "tshirt")
                        .iconSize()
                        .onTapGesture { isSmall.toggle() }
                        .accessibilityLabel("Small size")
                        .srcLine()
                        .accessibilityHint("Selects this size")
                }
            }
        }

        // 46. Expect BB40282. Drawing with a tap.
        Section {
            ControlCaption("46. Drawing with a tap: expect BB40282")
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
            .accessibilityHint("Shows the sales of each month")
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
    AccessibleNativeRolePartial()
}
