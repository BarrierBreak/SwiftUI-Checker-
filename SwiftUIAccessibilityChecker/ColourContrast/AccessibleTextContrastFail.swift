import SwiftUI

/// TEXT CONTRAST — Fail tier, solid backgrounds (WCAG 1.4.3 AA).
///
/// Every ratio here is below 3:1, which is the floor for LARGE text, so nothing on this screen
/// passes at any size or weight and no exemption applies. That is a deliberate choice rather
/// than a lack of ambition: the SwiftUI rule infers the large-vs-normal threshold from the
/// element's frame height, so a control between 3:1 and 4.5:1 would be a pass or a failure
/// depending on its padding. Keeping every ratio under the lenient threshold makes the verdict
/// a fact about the colours instead of a fact about the layout.
///
/// Two rows fail in a way that looks like the opposite of a contrast bug:
///
///   • Row 7 is dark-on-dark rather than light-on-light. The sampler splits a crop by
///     luminance and does not assume which side the text is on, so an inverted pairing has to
///     come out as a failure the same way a washed-out one does.
///   • Row 10 is white text on white background — a real regression shape, usually from a
///     theme change that updated one colour and not the other. The text is invisible, the
///     ratio is 1.00:1, and the element is still in the accessibility tree announcing content
///     nobody can see.
///
/// Rows 11 to 14 test the two rules by ID: BB40018 (standard text, 4.5:1) and BB40020 (large
/// text, 3:1). They set their own weight, because the other rows are all drawn heavy, which
/// makes them large text from 14pt up.
///
/// Rows 15 to 46 do the same for the other components that show text.
///
/// In rows 11 to 46, "expect" says what these two rules must do. "No result" means
/// that neither may report the row. The colors, ratios, and sizes were measured on the
/// screen that iOS draws, in light and dark mode, at the default text size.
///
/// iOS changes the colors of its own picker wheel and tab bar (rows 29 and 30). For these
/// rows, the list shows the colors on the screen, not the ones in the code.
///
/// Element-by-element:
///   1.  Body 17pt         — #B4B4B4 on #FFFFFF → 2.07:1
///   2.  Large 18pt        — #B4B4B4 on #FFFFFF → 2.07:1
///   3.  Bold 14pt         — #B4B4B4 on #FFFFFF → 2.07:1
///   4.  Button title      — #FFFFFF on #34C759 → 2.22:1
///   5.  Caption 13pt      — #A6A6A6 on #FFFFFF → 2.43:1
///   6.  Link 15pt         — #7EB8F0 on #FFFFFF → 2.10:1
///   7.  Dark on dark 15pt — #5A5A5E on #1C1C1E → 2.48:1
///   8.  Badge 11pt        — #FFFFFF on #7FC4F0 → 1.90:1
///   9.  Error 13pt        — #FF9A94 on #FFFFFF → 2.04:1
///   10. Invisible 17pt    — #FFFFFF on #FFFFFF → 1.00:1
///   11. Typed text 17pt   — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   12. Banner 15pt       — #FFFFFF on #FFCC00 → 1.51:1  expect BB40018
///   13. Title 28pt bold   — #C7C7CC on #FFFFFF → 1.68:1  expect BB40020
///   14. Button 20pt bold  — #FFFFFF on #FF9500 → 2.20:1  expect BB40020
///   15. Text box 17pt     — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   16. Text box 24pt     — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40020
///   17. Text field 24pt   — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40020
///   18. Placeholder 17pt  — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   19. Password hint 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   20. Search text 17pt  — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   21. Link in text 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   22. Link 20pt bold    — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40020
///   23. Colored word 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   24. Colored word 24pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40020
///   25. Filled button 17pt — #FFFFFF on #FF9500 → 2.20:1  expect BB40018
///   26. Filled button 20pt bold — #FFFFFF on #FF9500 → 2.20:1  expect BB40020
///   27. Menu button 17pt  — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   28. Picker menu 17pt  — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   29. Picker wheel 22pt — #B1B1B2 on #F4F4F5 → 1.95:1  expect BB40020
///   30. Tab bar item      — #DEDEDE on #EBEBEB → 1.13:1  expect BB40018
///   31. Bar title 17pt    — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   32. Toolbar button 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   33. List row 17pt     — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   34. List header 20pt bold — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40020
///   35. Toggle label 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   36. Stepper label 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   37. Date label 17pt   — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   38. Progress label 15pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   39. Icon label 17pt   — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   40. Navigation link 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   41. Expanding section 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   42. Group box title 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   43. Color picker label 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   44. Gauge label 17pt  — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   45. Labeled value 17pt — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///   46. Empty state 17pt  — #B4B4B4 on #FFFFFF → 2.07:1  expect BB40018
///
/// Deliberately broken; reference only.
struct AccessibleTextContrastFail: View {

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // 1. Light grey body text. Below the large-text floor, so making the type
                    // bigger does not rescue it — rows 1 to 3 are the same colour at three
                    // sizes to make exactly that point.
                    contrastCard("Body text at 17pt", size: 17, foreground: "#B4B4B4")
                        .srcLine()

                    // 2. The same colour at 18pt. The size relaxation is a floor of 3:1, not
                    // an exemption.
                    contrastCard("Large headline at 18pt", size: 18, foreground: "#B4B4B4")
                        .srcLine()

                    // 3. And at 14pt, which does qualify as large text when bold, and still
                    // falls short.
                    contrastCard("Bold 14pt heading", size: 14, foreground: "#B4B4B4")
                        .srcLine()

                    // 4. White on the bright system green. This pairing is everywhere in
                    // shipping apps because it looks correct on a calibrated display at full
                    // brightness.
                    Button {
                        // Intentionally does nothing: this screen is about the title's colour.
                    } label: {
                        cardBody("Continue", size: 17,
                                 foreground: "#FFFFFF", background: "#34C759")
                    }
                    .srcLine()

                    // 5. Caption at 2.43:1 — greyed out because it is "less important".
                    contrastCard("Last updated 3 minutes ago", size: 13, foreground: "#A6A6A6")
                        .srcLine()

                    // 6. A pale link colour. Links carry a second obligation under 1.4.1 —
                    // they must not rely on colour alone to be identifiable — but this row
                    // fails 1.4.3 on its own terms first.
                    contrastCard("View documentation", size: 15, foreground: "#7EB8F0")
                        .srcLine()

                    // 7. Dark on dark: the same failure at the opposite polarity.
                    contrastCard("Dark text on a dark panel", size: 15,
                                 foreground: "#5A5A5E", background: "#1C1C1E")
                        .srcLine()

                    // 8. Small text on a pale tint — the worst pairing on the screen, and
                    // badges are usually the last thing anyone checks.
                    contrastCard("3 NEW", size: 11,
                                 foreground: "#FFFFFF", background: "#7FC4F0")
                        .srcLine()

                    // 9. A washed-out red that reads as pink and does not register as an
                    // error to anyone.
                    contrastCard("Enter a valid email address", size: 13, foreground: "#FF9A94")
                        .srcLine()

                    // 10. White on white. Invisible, still in the accessibility tree, still
                    // announced by VoiceOver. The mismatch between what is announced and what
                    // is visible is the tell.
                    contrastCard("This paragraph is invisible", size: 17, foreground: "#FFFFFF")
                        .srcLine()

                    // 11. Expect BB40018. Text that the user typed. It is standard text, not a placeholder.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Full name")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextField("Full name", text: .constant("Jane Cooper"))
                            .textContentType(.name)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .padding(10)
                            .frame(maxWidth: 300, alignment: .leading)
                            .background(Color(hex: "#FFFFFF"))
                            .srcLine()
                    }

                    // 12. Expect BB40018. White on yellow: a warning banner in the stock colors.
                    contrastCard("Your trial ends tomorrow", size: 15, weight: .regular,
                                 foreground: "#FFFFFF", background: "#FFCC00")
                        .srcLine()

                    // 13. Expect BB40020. A screen title. At 28pt bold it needs only 3:1, and it
                    // doesn't reach that either.
                    contrastCard("Order history", size: 28, weight: .bold, foreground: "#C7C7CC")
                        .accessibilityAddTraits(.isHeader)
                        .srcLine()

                    // 14. Expect BB40020. A 20pt bold title is large text, so this belongs to the large
                    // text rule.
                    Button {
                        // Intentionally does nothing: this screen is about the title's color.
                    } label: {
                        cardBody("Get started", size: 20, weight: .bold,
                                 foreground: "#FFFFFF", background: "#FF9500")
                    }
                    .srcLine()

                    // 15. Expect BB40018. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Delivery notes")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextEditor(text: .constant("Leave the parcel with a neighbor"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .frame(height: 60)
                            .accessibilityLabel("Delivery notes")
                            .srcLine()
                    }

                    // 16. Expect BB40020. The same text box with large text.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Message to driver")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextEditor(text: .constant("Call me on arrival"))
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .frame(height: 72)
                            .accessibilityLabel("Message to driver")
                            .srcLine()
                    }

                    // 17. Expect BB40020. Large text that the user typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Postal code")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextField("Postal code", text: .constant("90210"))
                            .textContentType(.postalCode)
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .srcLine()
                    }

                    // 18. Expect BB40018. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("City")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextField("City", text: .constant(""), prompt: Text("City or town").foregroundColor(Color(hex: "#B4B4B4")))
                            .textContentType(.addressCity)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .srcLine()
                    }

                    // 19. Expect BB40018. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("New password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        SecureField("New password", text: .constant(""), prompt: Text("At least 12 characters").foregroundColor(Color(hex: "#B4B4B4")))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .srcLine()
                    }

                    // 20. Expect BB40018. The search text. `.searchable` has no setting for its color, so apps
                    // that change it build the field like this.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Search products")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(Color(hex: "#3D3D3D"))
                                .accessibilityHidden(true)
                            TextField("Search products", text: .constant("Running shoes"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#B4B4B4"))
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(hex: "#FFFFFF"))
                        .border(Color(hex: "#767676"))
                    }

                    // 21. Expect BB40018. Only the link has this color. The rest of the sentence is dark.
                    Text("Read our [privacy policy](https://example.com/privacy) first.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .tint(Color(hex: "#B4B4B4"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 22. Expect BB40020. A link on its own, in large text.
                    Link("Track your order", destination: URL(string: "https://example.com/orders")!)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#B4B4B4"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 23. Expect BB40018. Only the last word has this color.
                    Text("Your trial ends \(Text("tomorrow").foregroundColor(Color(hex: "#B4B4B4")))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 24. Expect BB40020. The same in large text.
                    Text("Total \(Text("42 dollars").foregroundColor(Color(hex: "#B4B4B4")))")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 25. Expect BB40018. A button in a system style. The style draws the background.
                    Button("Pay now") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(Color(hex: "#FF9500"))
                        .srcLine()

                    // 26. Expect BB40020. The same button with a large title.
                    Button("Check out") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(Color(hex: "#FF9500"))
                        .srcLine()

                    // 27. Expect BB40018. A button that opens a menu.
                    Menu {
                        Button("Newest first") {}
                        Button("Oldest first") {}
                    } label: {
                        Text("Sort by date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 28. Expect BB40018. The value of a picker in the menu style.
                    // `.segmented` has no setting for its text color.
                    Picker("Size", selection: .constant("Medium")) {
                        Text("Medium").tag("Medium")
                        Text("Large").tag("Large")
                    }
                    .pickerStyle(.menu)
                    .tint(Color(hex: "#B4B4B4"))
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 29. Expect BB40020. The rows of a picker wheel. iOS draws a gray band behind the chosen one.
                    Picker("Country", selection: .constant("Canada")) {
                        Text("Canada")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .tag("Canada")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 30. Expect BB40018. The title of the selected tab. SwiftUI has no setting for the others.
                    TabView {
                        Text("Welcome back")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .tabItem { Label("Home", systemImage: "house") }
                        Text("No orders yet")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .tabItem { Label("Orders", systemImage: "bag") }
                    }
                    .tint(Color(hex: "#B4B4B4"))
                    .frame(height: 160)
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 31. Expect BB40018. The title of a navigation bar.
                    // 32. Expect BB40018. A text button in it.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .principal) {
                                    Text("Account")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(Color(hex: "#B4B4B4"))
                                        .accessibilityAddTraits(.isHeader)
                                }
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button {
                                    } label: {
                                        Text("Archive")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#B4B4B4"))
                                    }
                                }
                            }
                    }
                    .frame(height: 120)
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 33. Expect BB40018. A row of a list.
                    // 34. Expect BB40020. The header above it.
                    List {
                        Section {
                            Text("Home address")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#B4B4B4"))
                                .listRowBackground(Color(hex: "#FFFFFF"))
                        } header: {
                            Text("Saved places")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(hex: "#B4B4B4"))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                        }
                    }
                    .listStyle(.plain)
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 35. Expect BB40018. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Order updates")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 36. Expect BB40018. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of guests")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .accessibilityValue("2")
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 37. Expect BB40018. The label of a date picker. The date itself has no setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Delivery date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 38. Expect BB40018. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Uploading photos")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 39. Expect BB40018. Text with an icon beside it.
                    Label {
                        Text("Downloads")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    } icon: {
                        Image(systemName: "arrow.down.circle")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 40. Expect BB40018. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Order details")
                        } label: {
                            Text("See all orders")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#B4B4B4"))
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()
                    }
                    .frame(height: 100)
                    .environment(\.colorScheme, .light)

                    // 41. Expect BB40018. The label of an expanding section.
                    DisclosureGroup {
                        Text("Free over 50 dollars")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } label: {
                        Text("Shipping costs")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 42. Expect BB40018. The title of a group box.
                    GroupBox {
                        Text("2 items")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } label: {
                        Text("Your basket")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                            .srcLine()
                    }
                    .backgroundStyle(Color(hex: "#FFFFFF"))

                    // 43. Expect BB40018. The label of a color picker.
                    ColorPicker(selection: .constant(Color(hex: "#0B5FA5"))) {
                        Text("Card color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 44. Expect BB40018. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Battery level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .gaugeStyle(.linearCapacity)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 45. Expect BB40018. The value beside a label. The label is dark.
                    LabeledContent {
                        Text("Paid by card")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    } label: {
                        Text("Payment")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 46. Expect BB40018. The message of an empty screen. Its title is dark.
                    ContentUnavailableView {
                        Text("No reviews yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } description: {
                        Text("Your reviews appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#B4B4B4"))
                    }
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()
                }
                .padding()
            }
            .navigationTitle("Text Contrast (Fail)")
        }
    }
}

#Preview {
    AccessibleTextContrastFail()
}
