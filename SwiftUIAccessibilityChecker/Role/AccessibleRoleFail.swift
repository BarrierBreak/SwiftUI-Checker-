import SwiftUI

/// Worst-case tier: this is not just missing roles — several controls are
/// given the WRONG role outright, actively misleading VoiceOver users
/// about how something behaves. A wrong role is often worse than no role,
/// because it sets an incorrect expectation instead of just an absent one.
/// Deliberately broken; reference only.
struct AccessibleRoleFail: View {

    @State private var isWifiOnlyFilterOn = false
    @State private var selectedShippingOption = 0
    @State private var brightness: Double = 0.5
    
    @Environment(\.openURL) private var openURL

    private let shippingOptions = ["Standard (5-7 days)", "Express (2-3 days)", "Overnight"]

    var body: some View {
        NavigationStack {
            Form {

                // MARK: Custom button — WRONG role
                Section {
                    Text("Refresh")
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(Color.accentColor.opacity(0.15))
                        .clipShape(Capsule())
                        .onTapGesture { print("click")/* refresh action */ }
                        .srcLine()
                        // Actively wrong: tells VoiceOver this is
                        // definitely NOT interactive, despite the tap
                        // gesture right above it actually doing something.
                       // .accessibilityAddTraits(.isButton)
                }

                // MARK: Section header — no header at all, no context
                Section {
                    Text("Wi-Fi, Bluetooth, and other radios")
                }

                // MARK: Custom link — WRONG role
                Section {
                    Text("View documentation")
                        .foregroundStyle(.blue)
                        .underline()
                        .onTapGesture {
                            if let url = URL(string: "https://www.apple.com/documentation") {
                                openURL(url)
                            }
                        }
                        .srcLine()
                        // Actively wrong: announced as "button" when it's
                        // really a link — a VoiceOver user familiar with
                        // link conventions gets the wrong mental model,
                        // e.g. expecting it to open in a new context vs.
                        // trigger an in-place action.
                       // .accessibilityAddTraits(.isButton)
                        // FIX — correct role for link-like behavior:
                        // .accessibilityAddTraits(.isLink)
                }

                // MARK: Custom filter chip — no grouping, no role at all
                Section {
                    HStack {
                        Image(systemName: isWifiOnlyFilterOn ? "checkmark.square.fill" : "square")
                        Text("Wi-Fi Only")
                    }
                    .onTapGesture { isWifiOnlyFilterOn.toggle() }
                        .srcLine()
                    // No .accessibilityElement(children: .combine) and no
                    // traits — VoiceOver swipes through the checkbox image
                    // and the text as two separate, unrelated, non-
                    // interactive elements. Nothing indicates this can be
                    // tapped at all, let alone toggled.
                }

                // MARK: Custom radio rows — no grouping, no role, no state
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
                            .srcLine()
                        // Same problem as the filter chip: each row reads
                        // as plain, non-interactive text. Worse, the
                        // checkmark image (when present) reads as its own
                        // separate, unlabeled "checkmark" element with no
                        // connection to the row it belongs to.
                    }
                }

                // MARK: Custom adjustable dial — WRONG role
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
                        .srcLine()
                    // Actively wrong: marked as a simple button, implying
                    // one double-tap does something discrete — instead of
                    // a continuous control a VoiceOver user adjusts by
                    // swiping up/down. Double-tapping this does nothing,
                    // which reads as a broken button, not a working dial.
                    .accessibilityAddTraits(.isButton)
                }

                // MARK: Decorative icon — WRONG role
                Section {
                    Image(systemName: "sparkle")
                        .onTapGesture { /* hidden easter egg */ }
                        .srcLine()
                        // Actively wrong: implies a real, discoverable
                        // control exists here. A VoiceOver user who
                        // double-taps expecting a meaningful action gets
                        // nothing recognizable back.
                        .accessibilityAddTraits(.isButton)
                }

                // The rows for BB40042 and BB40043 start here.
                RoleTextRows()
            }
        }
    }
}

// MARK: - BB40042 and BB40043

/// BB40042: text works as a link, but has no link role.
/// BB40043: text works as a button, but has no button role.
///
/// Rows 1 to 12 open a web page, Mail, or Phone, so each one is a link.
/// Rows 13 to 27 do something on this screen, so each one is a button.
/// None of them tells VoiceOver its role.
private struct RoleTextRows: View {

    @Environment(\.openURL) private var openURL
    @State private var actionCount = 0
    @State private var chosenSize = "Small"
    @State private var isPlanChosen = true

    private let helpPage = URL(string: "https://www.example.com/help")!
    private let linkColor = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    })

    var body: some View {
        linkRows
        buttonRows
    }

    // MARK: Text that works as a link

    @ViewBuilder private var linkRows: some View {
        Section {
            RoleTitle("Text that works as a link")
        }

        // 1. Expect BB40042. Web address.
        Section {
            RoleCaption("1. Web address: expect BB40042")
            Text(verbatim: "www.example.com/returns")
                .onTapGesture { openURL(URL(string: "https://www.example.com/returns")!) }
                .srcLine()
        }

        // 2. Expect BB40042. Underlined text.
        Section {
            RoleCaption("2. Underlined text: expect BB40042")
            Text("Terms of use")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "https://www.example.com/terms")!) }
                .srcLine()
        }

        // 3. Expect BB40042. Plain text.
        Section {
            RoleCaption("3. Plain text: expect BB40042")
            Text("Visit the help center")
                .onTapGesture { openURL(helpPage) }
                .srcLine()
                .accessibilityAddTraits(.isStaticText)
        }

        // 4. Expect BB40042. Heading that opens a page.
        Section {
            RoleCaption("4. Heading that opens a page: expect BB40042")
            Text("Visit our new store")
                .font(.headline)
                .onTapGesture { openURL(URL(string: "https://www.example.com/store")!) }
                .srcLine()
        }

        // 5. Expect BB40042. Email link.
        Section {
            RoleCaption("5. Email link: expect BB40042")
            Text("Email the support team")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "mailto:support@example.com")!) }
                .srcLine()
        }

        // 6. Expect BB40042. Phone link.
        Section {
            RoleCaption("6. Phone link: expect BB40042")
            Text("Call the support team")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "tel:5550100")!) }
                .srcLine()
        }

        // 7. Expect BB40042. Text with a TapGesture.
        Section {
            RoleCaption("7. Text with a TapGesture: expect BB40042")
            Text("Privacy policy")
                .gesture(TapGesture().onEnded { openURL(URL(string: "https://www.example.com/privacy")!) })
                .srcLine()
        }

        // 8. Expect BB40042. Text and icon in a tappable stack.
        Section {
            RoleCaption("8. Text and icon in a tappable stack: expect BB40042")
            HStack {
                Text("Shipping policy")
                Spacer()
                Image(systemName: "arrow.up.right")
                    .accessibilityHidden(true)
            }
            .contentShape(Rectangle())
            .onTapGesture { openURL(URL(string: "https://www.example.com/shipping")!) }
            .srcLine()
        }

        // 9. Expect BB40042. Own view.
        Section {
            RoleCaption("9. Own view: expect BB40042")
            RoleTag(title: "Visit the careers page")
                .onTapGesture { openURL(URL(string: "https://www.example.com/careers")!) }
                .srcLine()
        }

        // 10. Expect BB40042. Label.
        Section {
            RoleCaption("10. Label: expect BB40042")
            Label("Size guide on our website", systemImage: "ruler")
                .onTapGesture { openURL(URL(string: "https://www.example.com/sizes")!) }
                .srcLine()
        }

        // 11. Expect BB40042. Section footer.
        Section {
            RoleCaption("11. Section footer: expect BB40042")
        } footer: {
            Text("Return policy on our website")
                .onTapGesture { openURL(URL(string: "https://www.example.com/return-policy")!) }
                .srcLine()
        }

        // 12. Expect BB40042. Sentence with an underlined part.
        Section {
            RoleCaption("12. Sentence with an underlined part: expect BB40042")
            Text("Read our \(Text("cookie policy").underline())")
                .onTapGesture { openURL(URL(string: "https://www.example.com/cookies")!) }
                .srcLine()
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

        // 13. Expect BB40043. Text with a tap.
        Section {
            RoleCaption("13. Text with a tap: expect BB40043")
            Text("Add to cart")
                .onTapGesture { actionCount += 1 }
                .srcLine()
        }

        // 14. Expect BB40043. Text that looks like a button.
        Section {
            RoleCaption("14. Text that looks like a button: expect BB40043")
            Text("Subscribe")
                .foregroundStyle(.white)
                .padding(.vertical, 12)
                .padding(.horizontal, 24)
                .background(Color(red: 0, green: 0.28, blue: 0.7), in: Capsule())
                .gesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
        }

        // 15. Expect BB40043. Blue text.
        Section {
            RoleCaption("15. Blue text: expect BB40043")
            Text("Edit")
                .font(.title3.bold())
                .foregroundStyle(.blue)
                .highPriorityGesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
                .accessibilityAddTraits(.isStaticText)
        }

        // 16. Expect BB40043. Text that opens a panel on this screen.
        Section {
            RoleCaption("16. Text that opens a panel on this screen: expect BB40043")
            Text("Open filters")
                .simultaneousGesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
        }

        // 17. Expect BB40043. Text with a long press.
        Section {
            RoleCaption("17. Text with a long press: expect BB40043")
            Text("Hold to record")
                .onLongPressGesture { actionCount += 1 }
                .srcLine()
        }

        // 18. Expect BB40043. Card with two lines of text.
        Section {
            RoleCaption("18. Card with two lines of text: expect BB40043")
            VStack(alignment: .leading) {
                Text("Gift wrap")
                Text("Adds a box and a card")
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .accessibilityElement(children: .combine)
            .srcLine()
        }

        // 19. Expect BB40043. Text and icon in a tappable stack.
        Section {
            RoleCaption("19. Text and icon in a tappable stack: expect BB40043")
            HStack {
                Text("Show all sizes")
                Spacer()
                Image(systemName: "chevron.down")
                    .accessibilityHidden(true)
            }
            .contentShape(Rectangle())
            .onTapGesture { actionCount += 1 }
            .srcLine()
        }

        // 20. Expect BB40043. Own view.
        Section {
            RoleCaption("20. Own view: expect BB40043")
            RoleTag(title: "Monthly plan")
                .onTapGesture { isPlanChosen.toggle() }
                .srcLine()
        }

        // 21. Expect BB40043. Label.
        Section {
            RoleCaption("21. Label: expect BB40043")
            Label("Save for later", systemImage: "bookmark")
                .onTapGesture { actionCount += 1 }
                .srcLine()
        }

        // 22. Expect BB40043. Name and value.
        Section {
            RoleCaption("22. Name and value: expect BB40043")
            LabeledContent("Quantity", value: "2")
                .onTapGesture { actionCount += 1 }
                .srcLine()
        }

        // 23. Expect BB40043. Text on a picture.
        Section {
            RoleCaption("23. Text on a picture: expect BB40043")
            Color(red: 0.16, green: 0.2, blue: 0.3)
                .frame(height: 80)
                .overlay {
                    Text("Change photo")
                        .foregroundStyle(.white)
                        .onTapGesture { actionCount += 1 }
                        .srcLine()
                }
        }

        // 24. Expect BB40043. Section header.
        Section {
            RoleCaption("24. Section header: expect BB40043")
        } header: {
            Text("Clear history")
                .onTapGesture { actionCount += 1 }
                .srcLine()
        }

        // 25. Expect BB40043. Rows from a loop.
        Section {
            RoleCaption("25. Rows from a loop: expect BB40043")
            ForEach(["Small", "Medium", "Large"], id: \.self) { size in
                Text(size)
                    .onTapGesture { chosenSize = size }
                    .srcLine()
            }
        }

        // 26. Expect BB40043. Bold text from Markdown.
        Section {
            RoleCaption("26. Bold text from Markdown: expect BB40043")
            Text("**Apply coupon**")
                .onTapGesture { actionCount += 1 }
                .srcLine()
        }

        // 27. Expect BB40043. Text in a grid.
        Section {
            RoleCaption("27. Text in a grid: expect BB40043")
            Grid(alignment: .leading) {
                GridRow {
                    Text("Total")
                    Text("Show price details")
                        .onTapGesture { actionCount += 1 }
                        .srcLine()
                }
            }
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
    AccessibleRoleFail()
}

