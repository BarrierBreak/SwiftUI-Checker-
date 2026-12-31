import SwiftUI

/// Partial tier: every control's NAME/visible text is still present, but
/// the ROLE (accessibility trait) is simply omitted rather than set
/// correctly. Result: VoiceOver can still read the text, but misreports or
/// under-reports what kind of control it is — a button reads as static
/// text, a link reads as static text, a filter chip never announces its
/// selected state, radio rows never reveal which one is chosen, and the
/// adjustable dial is completely unreachable by VoiceOver's adjust gesture
/// even though a sighted user can drag it freely.
struct AccessibleRolePartial: View {

    @State private var isWifiOnlyFilterOn = false
    @State private var selectedShippingOption = 0
    @State private var brightness: Double = 0.5
    @Environment(\.openURL) private var openURL


    private let shippingOptions = ["Standard (5-7 days)", "Express (2-3 days)", "Overnight"]

    var body: some View {
        NavigationStack {
            Form {

                // MARK: Custom button — role omitted
                Section {
                    Text("Refresh")
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(Color.accentColor.opacity(0.15))
                        .clipShape(Capsule())
                        .onTapGesture { /* refresh action */ }
                        .srcLine()
                        // No .isButton — VoiceOver reads "Refresh" as plain
                        // text, with no indication it's actionable.
                }

                // MARK: Section header — role omitted
                Section {
                    Text("Wi-Fi, Bluetooth, and other radios")
                } header: {
                    Text("Connectivity")
                        // No .isHeader — looks like a heading, isn't one
                        // for VoiceOver's rotor.
                }

                // MARK: Custom link — role omitted
                Section {
                    Text("View documentation")
                        .foregroundStyle(.blue)
                        .underline()
                        //.onTapGesture {
                            .onTapGesture {
                                if let url = URL(string: "https://www.apple.com/documentation") {
                                    openURL(url)
                                }
                            }
                       // }
                        .srcLine()
                      //  .accessibilityAddTraits(.isLink)
                        // No .isLink — VoiceOver has no idea this behaves
                        // differently from any other line of text.
                }

                // MARK: Custom filter chip — role incomplete
                Section {
                    HStack {
                        Image(systemName: isWifiOnlyFilterOn ? "checkmark.square.fill" : "square")
                        Text("Wi-Fi Only")
                    }
                    .onTapGesture { isWifiOnlyFilterOn.toggle() }
                    .accessibilityElement(children: .combine)
                        .srcLine()
                    // .isButton is present, so VoiceOver knows it's
                    // actionable — but .isSelected is never applied, so
                    // toggling it on/off is invisible to VoiceOver users.
                    .accessibilityAddTraits(.isButton)
                }

                // MARK: Custom radio-style rows — role incomplete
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
                        // Every row is a button, but none is ever marked
                        // .isSelected — VoiceOver users can't tell which
                        // shipping option is currently chosen.
                        .accessibilityAddTraits(.isButton)
                    }
                }

                // MARK: Custom adjustable dial — role omitted entirely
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
                    // No .accessibilityAdjustableAction — VoiceOver focuses
                    // this element and reads its value, but swiping up/down
                    // does nothing. The drag gesture that sighted users rely
                    // on is simply unreachable under VoiceOver.
                }

                // MARK: Decorative icon — left at SwiftUI's default
                Section {
                    Image(systemName: "sparkle")
                        .onTapGesture { /* hidden easter egg */ }
                        .srcLine()
                        // Not hidden — SwiftUI's Image is an accessibility
                        // element by default with an implicit .isImage
                        // trait, so VoiceOver announces "sparkle, image":
                        // harmless, but noisy and unhelpful for a pure
                        // decoration nobody needs to hear about.
                }

                // The rows for BB40042 and BB40043 start here.
                RoleTextRows()
            }
            .navigationTitle("Accessible Roles (Partial)")
        }
    }
}

// MARK: - BB40042 and BB40043

/// BB40042: text works as a link, but has no link role.
/// BB40043: text works as a button, but has no button role.
///
/// Rows 1 to 12 open a web page, Mail, or Phone, so each one is a link.
/// Rows 13 to 27 do something on this screen, so each one is a button.
/// The code gives VoiceOver a hint, a value, a state, or a part of the role,
/// but not the role that the text needs.
private struct RoleTextRows: View {

    @Environment(\.openURL) private var openURL
    @State private var actionCount = 0
    @State private var chosenSize = "Small"
    @State private var isPlanChosen = true
    @State private var signedInName: String?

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
                .accessibilityHint("Opens in Safari")
        }

        // 2. Expect BB40042. Underlined text.
        Section {
            RoleCaption("2. Underlined text: expect BB40042")
            Text("Terms of use")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "https://www.example.com/terms")!) }
                .srcLine()
                // The name says "link", but the role is still missing.
                .accessibilityLabel("Terms of use, link")
        }

        // 3. Expect BB40042. Plain text.
        Section {
            RoleCaption("3. Plain text: expect BB40042")
            Text("Visit the help center")
                .onTapGesture { openURL(helpPage) }
                .srcLine()
                // Nobody is signed in, so the role is missing.
                .accessibilityAddTraits(signedInName == nil ? [] : .isLink)
        }

        // 4. Expect BB40042. Heading that opens a page.
        Section {
            RoleCaption("4. Heading that opens a page: expect BB40042")
            Text("Visit our new store")
                .font(.headline)
                .onTapGesture { openURL(URL(string: "https://www.example.com/store")!) }
                .srcLine()
                // VoiceOver says that this is a heading, but not that it opens a page.
                .accessibilityAddTraits(.isHeader)
        }

        // 5. Expect BB40042. Email link.
        Section {
            RoleCaption("5. Email link: expect BB40042")
            Text("Email the support team")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "mailto:support@example.com")!) }
                .srcLine()
                .accessibilityHint("Opens Mail")
        }

        // 6. Expect BB40042. Phone link.
        Section {
            RoleCaption("6. Phone link: expect BB40042")
            Text("Call the support team")
                .foregroundStyle(linkColor)
                .underline()
                .onTapGesture { openURL(URL(string: "tel:5550100")!) }
                .srcLine()
                .accessibilityLabel("Call the support team, link")
        }

        // 7. Expect BB40042. Text with a TapGesture.
        Section {
            RoleCaption("7. Text with a TapGesture: expect BB40042")
            Text("Privacy policy")
                .gesture(TapGesture().onEnded { openURL(URL(string: "https://www.example.com/privacy")!) })
                .srcLine()
                // The last line removes the role again.
                .accessibilityAddTraits(.isLink)
                .accessibilityRemoveTraits(.isLink)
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
            .accessibilityHint("Opens in Safari")
        }

        // 9. Expect BB40042. Own view.
        Section {
            RoleCaption("9. Own view: expect BB40042")
            RoleTag(title: "Visit the careers page")
                .onTapGesture { openURL(URL(string: "https://www.example.com/careers")!) }
                .srcLine()
                .accessibilityValue("Link")
        }

        // 10. Expect BB40042. Label.
        Section {
            RoleCaption("10. Label: expect BB40042")
            Label("Size guide on our website", systemImage: "ruler")
                .onTapGesture { openURL(URL(string: "https://www.example.com/sizes")!) }
                .srcLine()
                .accessibilityHint("Opens in Safari")
        }

        // 11. Expect BB40042. Section footer.
        Section {
            RoleCaption("11. Section footer: expect BB40042")
        } footer: {
            Text("Return policy on our website")
                .onTapGesture { openURL(URL(string: "https://www.example.com/return-policy")!) }
                .srcLine()
                .accessibilityHint("Opens in Safari")
        }

        // 12. Expect BB40042. Sentence with an underlined part.
        Section {
            RoleCaption("12. Sentence with an underlined part: expect BB40042")
            Text("Read our \(Text("cookie policy").underline())")
                .onTapGesture { openURL(URL(string: "https://www.example.com/cookies")!) }
                .srcLine()
                .accessibilityLabel("Read our cookie policy, link")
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
                .accessibilityHint("Adds one item")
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
                // The name says "button", but the role is still missing.
                .accessibilityLabel("Subscribe, button")
        }

        // 15. Expect BB40043. Blue text.
        Section {
            RoleCaption("15. Blue text: expect BB40043")
            Text("Edit")
                .font(.title3.bold())
                .foregroundStyle(.blue)
                .highPriorityGesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
                // Nobody is signed in, so the role is missing.
                .accessibilityAddTraits(signedInName == nil ? [] : .isButton)
        }

        // 16. Expect BB40043. Text that opens a panel on this screen.
        Section {
            RoleCaption("16. Text that opens a panel on this screen: expect BB40043")
            Text("Open filters")
                .simultaneousGesture(TapGesture().onEnded { actionCount += 1 })
                .srcLine()
                .accessibilityValue("Closed")
        }

        // 17. Expect BB40043. Text with a long press.
        Section {
            RoleCaption("17. Text with a long press: expect BB40043")
            Text("Hold to record")
                .onLongPressGesture { actionCount += 1 }
                .srcLine()
                .accessibilityHint("Records a voice note")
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
            .accessibilityValue("Off")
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
            .accessibilityHint("Shows more sizes")
        }

        // 20. Expect BB40043. Own view.
        Section {
            RoleCaption("20. Own view: expect BB40043")
            RoleTag(title: "Monthly plan")
                .onTapGesture { isPlanChosen.toggle() }
                .srcLine()
                // VoiceOver says that this is selected, but not that it is a button.
                .accessibilityAddTraits(isPlanChosen ? .isSelected : [])
        }

        // 21. Expect BB40043. Label.
        Section {
            RoleCaption("21. Label: expect BB40043")
            Label("Save for later", systemImage: "bookmark")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                // The last line removes the role again.
                .accessibilityAddTraits(.isButton)
                .accessibilityRemoveTraits(.isButton)
        }

        // 22. Expect BB40043. Name and value.
        Section {
            RoleCaption("22. Name and value: expect BB40043")
            LabeledContent("Quantity", value: "2")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityHint("Changes the quantity")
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
                        .accessibilityHint("Shows your photos")
                }
        }

        // 24. Expect BB40043. Section header.
        Section {
            RoleCaption("24. Section header: expect BB40043")
        } header: {
            Text("Clear history")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                // VoiceOver says that this is a heading, but not that it is a button.
                .accessibilityAddTraits(.isHeader)
        }

        // 25. Expect BB40043. Rows from a loop.
        Section {
            RoleCaption("25. Rows from a loop: expect BB40043")
            ForEach(["Small", "Medium", "Large"], id: \.self) { size in
                Text(size)
                    .onTapGesture { chosenSize = size }
                    .srcLine()
                    .accessibilityAddTraits(chosenSize == size ? .isSelected : [])
            }
        }

        // 26. Expect BB40043. Bold text from Markdown.
        Section {
            RoleCaption("26. Bold text from Markdown: expect BB40043")
            Text("**Apply coupon**")
                .onTapGesture { actionCount += 1 }
                .srcLine()
                .accessibilityLabel("Apply coupon, button")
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
                        .accessibilityHint("Shows what the price includes")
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
    AccessibleRolePartial()
}
