import SwiftUI

/// Demonstrates ACCESSIBLE ROLE (SwiftUI accessibility trait), as opposed to
/// accessible NAME (AccessibleNamePass/Partial/Fail). Role tells VoiceOver
/// WHAT KIND of control something is — button, link, header, selected,
/// adjustable — independent of what it's called. Every custom (non-native)
/// control here gets the correct trait for how it behaves.
struct AccessibleRolePass: View {

    @State private var isWifiOnlyFilterOn = false
    @State private var selectedShippingOption = 0
    @State private var brightness: Double = 0.5

    private let shippingOptions = ["Standard (5-7 days)", "Express (2-3 days)", "Overnight"]

    var body: some View {
        NavigationStack {
            Form {

                // MARK: Custom button (not a real SwiftUI Button)
                Section {
                    Text("Refresh")
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(Color.accentColor.opacity(0.15))
                        .clipShape(Capsule())
                        .onTapGesture { /* refresh action */ }
                        .srcLine()
                        // Correct role: VoiceOver announces "Refresh, button"
                        // and offers the standard activate gesture/hint.
                        .accessibilityAddTraits(.isButton)
                }

                // MARK: Section header role
                Section {
                    Text("Wi-Fi, Bluetooth, and other radios")
                } header: {
                    Text("Connectivity")
                        // Correct role: rotor-navigable as a heading.
                        .accessibilityAddTraits(.isHeader)
                }

                // MARK: Custom link (not SwiftUI's Link view)
                Section {
                    Text("View documentation")
                        .foregroundStyle(.blue)
                        .underline()
                        .onTapGesture { /* open URL */ }
                        .srcLine()
                        // Correct role: VoiceOver announces "View documentation,
                        // link" instead of misrepresenting it as a button.
                        .accessibilityAddTraits(.isLink)
                }

                // MARK: Custom filter chip / checkbox
                Section {
                    HStack {
                        Image(systemName: isWifiOnlyFilterOn ? "checkmark.square.fill" : "square")
                        Text("Wi-Fi Only")
                    }
                    .onTapGesture { isWifiOnlyFilterOn.toggle() }
                    .accessibilityElement(children: .combine)
                        .srcLine()
                    // Correct role: button trait so VoiceOver knows it's
                    // actionable, PLUS .isSelected reflecting current state —
                    // both the role AND the state are conveyed.
                    .accessibilityAddTraits(isWifiOnlyFilterOn ? [.isButton, .isSelected] : .isButton)
                    .accessibilityValue(isWifiOnlyFilterOn ? "On" : "Off")
                }

                // MARK: Custom radio-style single-select rows
                Section {
                    ForEach(shippingOptions.indices, id: \.self) { index in
                        let isSelected = selectedShippingOption == index
                        HStack {
                            Text(shippingOptions[index])
                            Spacer()
                            if isSelected {
                                Image(systemName: "checkmark")
                            }
                        }
                        .onTapGesture { selectedShippingOption = index }
                        .accessibilityElement(children: .combine)
                            .srcLine()
                        // Correct role: each row is a button, and .isSelected
                        // marks exactly one as the current choice — mirrors
                        // how a native radio group would be perceived.
                        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
                    }
                }

                // MARK: Custom adjustable dial (hand-built, not a Slider)
                Section {
                    ZStack {
                        Circle().stroke(Color.gray.opacity(0.3), lineWidth: 6)
                        Circle()
                            .trim(from: 0, to: brightness)
                            .stroke(Color.yellow, lineWidth: 6)
                            .rotationEffect(.degrees(-90))
                    }
                    .frame(width: 60, height: 60)
                    .gesture(
                        DragGesture(minimumDistance: 0).onChanged { value in
                            brightness = min(max(value.location.x / 60, 0), 1)
                        }
                    )
                    .accessibilityElement()
                    .accessibilityLabel("Brightness")
                    .accessibilityValue("\(Int(brightness * 100)) percent")
                        .srcLine()
                    // Correct role: this modifier itself confers the
                    // adjustable role — VoiceOver users swipe up/down to
                    // change brightness instead of needing the drag gesture,
                    // which they can't perform the same way sighted users do.
                    .accessibilityAdjustableAction { direction in
                        switch direction {
                        case .increment: brightness = min(brightness + 0.1, 1)
                        case .decrement: brightness = max(brightness - 0.1, 0)
                        default: break
                        }
                    }
                }

                // MARK: Decorative icon — correctly given NO role
                Section {
                    Image(systemName: "sparkle")
                        .onTapGesture { /* hidden easter egg, not core functionality */ }
                        .srcLine()
                        // Correct role: nothing essential here, so it's
                        // removed from the accessibility tree entirely
                        // instead of confusing VoiceOver users with a
                        // decoration that appears interactive.
                        .accessibilityHidden(true)
                }

                // The rows for BB40042 and BB40043 start here.
                RoleTextRows()
            }
            .navigationTitle("Accessible Roles")
        }
    }
}

// MARK: - BB40042 and BB40043

/// BB40042 and BB40043: text that works as a link or a button, with its role.
///
/// Rows 1 to 12 open a web page, Mail, or Phone, and have the link role.
/// Rows 13 to 27 do something on this screen, and have the button role.
/// Rows 28 to 36 are correct code that only looks like the problem.
/// No row must get BB40042 or BB40043.
private struct RoleTextRows: View {

    @Environment(\.openURL) private var openURL
    @State private var actionCount = 0
    @State private var chosenSize = "Small"
    @State private var isPlanChosen = true
    @State private var note = ""
    @FocusState private var isNoteFocused: Bool
    @State private var isReceiptOn = false

    private let helpPage = URL(string: "https://www.example.com/help")!
    private let linkColor = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    })

    var body: some View {
        linkRows
        buttonRows
        lookalikeRows
    }

    // MARK: Text that works as a link

    @ViewBuilder private var linkRows: some View {
        Section {
            RoleTitle("Text that works as a link")
        }

        // 1. Expect no result. Web address.
        Section {
            RoleCaption("1. Web address: expect no result")
            Text(verbatim: "www.example.com/returns")
                .onTapGesture { openURL(URL(string: "https://www.example.com/returns")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 2. Expect no result. Underlined text.
        Section {
            RoleCaption("2. Underlined text: expect no result")
            Text("Terms of use")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "https://www.example.com/terms")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 3. Expect no result. Plain text.
        Section {
            RoleCaption("3. Plain text: expect no result")
            Text("Visit the help center")
                .onTapGesture { openURL(helpPage) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 4. Expect no result. Heading that opens a page.
        Section {
            RoleCaption("4. Heading that opens a page: expect no result")
            Text("Visit our new store")
                .font(.headline)
                .onTapGesture { openURL(URL(string: "https://www.example.com/store")!) }
                .srcLine()
                .accessibilityAddTraits([.isHeader, .isLink])
        }

        // 5. Expect no result. Email link.
        Section {
            RoleCaption("5. Email link: expect no result")
            Text("Email the support team")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "mailto:support@example.com")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 6. Expect no result. Phone link.
        Section {
            RoleCaption("6. Phone link: expect no result")
            Text("Call the support team")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "tel:5550100")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 7. Expect no result. Text with a TapGesture.
        Section {
            RoleCaption("7. Text with a TapGesture: expect no result")
            Text("Privacy policy")
                .gesture(TapGesture().onEnded { openURL(URL(string: "https://www.example.com/privacy")!) })
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 8. Expect no result. Text and icon in a tappable stack.
        Section {
            RoleCaption("8. Text and icon in a tappable stack: expect no result")
            HStack {
                Text("Shipping policy")
                Spacer()
                Image(systemName: "arrow.up.right")
                    .accessibilityHidden(true)
            }
            .contentShape(Rectangle())
            .onTapGesture { openURL(URL(string: "https://www.example.com/shipping")!) }
            .srcLine()
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isLink)
        }

        // 9. Expect no result. Own view.
        Section {
            RoleCaption("9. Own view: expect no result")
            RoleTag(title: "Visit the careers page")
                .onTapGesture { openURL(URL(string: "https://www.example.com/careers")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 10. Expect no result. Label.
        Section {
            RoleCaption("10. Label: expect no result")
            Label("Size guide on our website", systemImage: "ruler")
                .onTapGesture { openURL(URL(string: "https://www.example.com/sizes")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 11. Expect no result. Section footer.
        Section {
            RoleCaption("11. Section footer: expect no result")
        } footer: {
            Text("Return policy on our website")
                .onTapGesture { openURL(URL(string: "https://www.example.com/return-policy")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }

        // 12. Expect no result. Sentence with an underlined part.
        Section {
            RoleCaption("12. Sentence with an underlined part: expect no result")
            Text("Read our \(Text("cookie policy").underline())")
                .onTapGesture { openURL(URL(string: "https://www.example.com/cookies")!) }
                .srcLine()
                .accessibilityAddTraits(.isLink)
        }
    }

    // MARK: Text that works as a button

    @ViewBuilder private var buttonRows: some View {
        Section {
            RoleTitle("Text that works as a button")
            Text("Actions done here: \(actionCount)")
        }
        .onChange(of: actionCount) {
            AccessibilityNotification.Announcement("Actions done here: \(actionCount)").post()
        }

        // 13. Expect no result. Text with a tap.
        Section {
            RoleCaption("13. Text with a tap: expect no result")
            Text("Add to cart")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 14. Expect no result. Text that looks like a button.
        Section {
            RoleCaption("14. Text that looks like a button: expect no result")
            Text("Subscribe")
                .foregroundStyle(.white)
                .padding(.vertical, 12)
                .padding(.horizontal, 24)
                .background(Color(red: 0, green: 0.28, blue: 0.7), in: Capsule())
                .gesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 15. Expect no result. Blue text.
        Section {
            RoleCaption("15. Blue text: expect no result")
            Text("Edit")
                .font(.title3.bold())
                .foregroundStyle(.blue)
                .highPriorityGesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 16. Expect no result. Text that opens a panel on this screen.
        Section {
            RoleCaption("16. Text that opens a panel on this screen: expect no result")
            Text("Open filters")
                .simultaneousGesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
                .accessibilityValue("Closed")
                .accessibilityAddTraits(.isButton)
        }

        // 17. Expect no result. Text with a long press.
        Section {
            RoleCaption("17. Text with a long press: expect no result")
            Text("Hold to record")
                .onLongPressGesture { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 18. Expect no result. Card with two lines of text.
        Section {
            RoleCaption("18. Card with two lines of text: expect no result")
            VStack(alignment: .leading) {
                Text("Gift wrap")
                Text("Adds a box and a card")
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .accessibilityElement(children: .combine)
            .srcLine()
            .accessibilityValue("Off")
            .accessibilityAddTraits(.isButton)
        }

        // 19. Expect no result. Text and icon in a tappable stack.
        Section {
            RoleCaption("19. Text and icon in a tappable stack: expect no result")
            HStack {
                Text("Show all sizes")
                Spacer()
                Image(systemName: "chevron.down")
                    .accessibilityHidden(true)
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .srcLine()
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isButton)
        }

        // 20. Expect no result. Own view.
        Section {
            RoleCaption("20. Own view: expect no result")
            RoleTag(title: "Monthly plan")
                .onTapGesture { isPlanChosen.toggle() }
                .srcLine()
                .accessibilityAddTraits(isPlanChosen ? [.isButton, .isSelected] : .isButton)
        }

        // 21. Expect no result. Label.
        Section {
            RoleCaption("21. Label: expect no result")
            Label("Save for later", systemImage: "bookmark")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 22. Expect no result. Name and value.
        Section {
            RoleCaption("22. Name and value: expect no result")
            LabeledContent("Quantity", value: "2")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 23. Expect no result. Text on a picture.
        Section {
            RoleCaption("23. Text on a picture: expect no result")
            Color(red: 0.16, green: 0.2, blue: 0.3)
                .frame(height: 80)
                .overlay {
                    Text("Change photo")
                        .foregroundStyle(.white)
                        .onTapGesture { actionCount += 1 }
                        .srcLine()
                        .accessibilityAddTraits(.isButton)
                }
        }

        // 24. Expect no result. Section header.
        Section {
            RoleCaption("24. Section header: expect no result")
        } header: {
            Text("Clear history")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits([.isHeader, .isButton])
        }

        // 25. Expect no result. Rows from a loop.
        Section {
            RoleCaption("25. Rows from a loop: expect no result")
            ForEach(["Small", "Medium", "Large"], id: \.self) { size in
                Text(size)
                    .onTapGesture { chosenSize = size }
                    .srcLine()
                    .accessibilityAddTraits(chosenSize == size ? [.isButton, .isSelected] : .isButton)
            }
        }

        // 26. Expect no result. Bold text from Markdown.
        Section {
            RoleCaption("26. Bold text from Markdown: expect no result")
            Text("**Apply coupon**")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityAddTraits(.isButton)
        }

        // 27. Expect no result. Text in a grid.
        Section {
            RoleCaption("27. Text in a grid: expect no result")
            Grid(alignment: .leading) {
                GridRow {
                    Text("Total")
                    Text("Show price details")
                        .onTapGesture { actionCount += 1 }
                        .srcLine()
                        .accessibilityAddTraits(.isButton)
                }
            }
        }
    }

    // MARK: Correct code that only looks like the problem

    @ViewBuilder private var lookalikeRows: some View {
        Section {
            RoleTitle("Correct code that looks like the problem")
        }

        // 28. Expect no result. Real link.
        Section {
            RoleCaption("28. Real link: expect no result")
            Link("Open the privacy policy", destination: URL(string: "https://www.example.com/privacy")!)
                .srcLine()
        }

        // 29. Expect no result. Web address without an action.
        Section {
            RoleCaption("29. Web address without an action: expect no result")
            Text(verbatim: "Receipts come from www.example.com.")
                .srcLine()
        }

        // 30. Expect no result. Real button.
        Section {
            RoleCaption("30. Real button: expect no result")
            Button {
                actionCount += 1
            } label: {
                Text("Add to wish list")
            }
            .srcLine()
        }

        // 31. Expect no result. Message with a swipe action.
        Section {
            RoleCaption("31. Message with a swipe action: expect no result")
            Text("Message from Mia")
                .swipeActions {
                    Button("Delete", role: .destructive) { actionCount += 1 }
                }
                .srcLine()
        }

        // 32. Expect no result. Form where a tap closes the keyboard.
        Section {
            RoleCaption("32. Form where a tap closes the keyboard: expect no result")
            VStack(alignment: .leading) {
                Text("Delivery note")
                TextField("Delivery note", text: $note)
                    .focused($isNoteFocused)
            }
            .contentShape(Rectangle())
            .onTapGesture { isNoteFocused = false }
            .srcLine()
        }

        // 33. Expect no result. Hidden text next to a real switch.
        Section {
            RoleCaption("33. Hidden text next to a real switch: expect no result")
            HStack {
                // A tap on the text also turns the switch on. VoiceOver reads only the switch.
                Text("Gift receipt")
                    .onTapGesture { isReceiptOn.toggle() }
                    .accessibilityHidden(true)
                Spacer()
                Toggle("Gift receipt", isOn: $isReceiptOn)
                    .labelsHidden()
                    .srcLine()
            }
        }

        // 34. Expect no result. Text with a context menu.
        Section {
            RoleCaption("34. Text with a context menu: expect no result")
            Text("Order number 4821")
                .contextMenu {
                    Button("Copy") { UIPasteboard.general.string = "4821" }
                }
                .srcLine()
        }

        // 35. Expect no result. Text that VoiceOver reads as a real button.
        Section {
            RoleCaption("35. Text that VoiceOver reads as a real button: expect no result")
            Text("Share this list")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityRepresentation {
                    Button("Share this list") { actionCount += 1 }
                }
        }

        // 36. Expect no result. Text with a real link in it.
        Section {
            RoleCaption("36. Text with a real link in it: expect no result")
            Text("Read the [return policy](https://www.example.com/returns)")
                .tint(linkColor)
                .srcLine()
        }
    }
}

/// Says what to expect from the sample below it.
private struct RoleCaption: View {
    let caption: String

    init(_ caption: String) { self.caption = caption }

    var body: some View {
        Text(caption)
            .font(.footnote)
    }
}

private struct RoleTitle: View {
    let title: String

    init(_ title: String) { self.title = title }

    var body: some View {
        Text(title)
            .font(.title2)
            .accessibilityAddTraits(.isHeader)
    }
}

/// A view that an app makes itself, with one text in it.
private struct RoleTag: View {
    let title: String

    var body: some View {
        Text(title)
            .padding(.vertical, 8)
    }
}

#Preview {
    AccessibleRolePass()
}
