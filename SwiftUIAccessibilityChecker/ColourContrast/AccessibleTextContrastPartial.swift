import SwiftUI

/// TEXT CONTRAST — Partial tier, solid backgrounds (WCAG 1.4.3 AA).
///
/// Nothing here is glaringly low contrast. Every sample is readable to most sighted users in
/// good light, which is exactly why these survive design review. They fail on the arithmetic,
/// and by margins small enough that how the rule is implemented decides the answer.
///
/// On UIKit that produces three distinct kinds of near-miss — rounding (4.478:1 read as 4.5),
/// threshold (bold at 13pt is NOT large text), and level (AA pass, AAA fail). On SwiftUI only
/// one of the three survives, and the reason is worth stating plainly because it is what makes
/// this the tier that tests the rule rather than the screen:
///
///   **Every ratio in rows 1 to 10 sits between 3:1 and 4.5:1** — the band where the verdict is
///   decided entirely by which threshold the rule picks. SwiftUI cannot read a font, so it
///   guesses "large text" from the element's frame HEIGHT, and `.padding(10)` around 17pt text
///   clears that guess. So these controls are judged against the LENIENT 3:1 bar for a reason
///   that has nothing to do with their type size, and most of them pass on that basis while
///   failing WCAG as written. The rounding cases are not reproducible here at all: the sampler
///   biases a measured ratio below its true value by an amount that depends on the glyph, so a
///   control at 4.478:1 cannot be distinguished from one at 4.52:1.
///
/// The exception is row 4. An interactive element is always held to the strict 4.5:1, because a
/// small label inside a 44pt touch target would otherwise measure as "large" purely because of
/// its tap area — so the button is the one control here whose threshold is not a layout
/// artefact, and the one whose verdict is worth pinning.
///
/// Rows 11 to 14 test the two rules by ID, right at the line between BB40018 (standard text,
/// 4.5:1) and BB40020 (large text, 3:1). They set their own weight, because the other rows are
/// all drawn heavy, which makes them large text from 14pt up.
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
/// Element-by-element — rows 1 to 10 are all in the 3:1–4.5:1 band:
///   1.  Body 17pt         — #777777 on #FFFFFF → 4.48:1  (misses AA by 0.02)
///   2.  Large 18pt        — #959595 on #FFFFFF → 3.00:1  (misses large AA by 0.005)
///   3.  Bold 13pt         — #8A8A8E on #FFFFFF → 3.44:1  (bold, but NOT large: needs 14pt)
///   4.  Button title      — #FFFFFF on #2F80ED → 3.87:1  (interactive → strict 4.5:1)
///   5.  Caption 13pt      — #8A8A8E on #FFFFFF → 3.44:1
///   6.  Cell subtitle     — #8A8A8E on #FFFFFF → 3.44:1
///   7.  Section header    — #8A8A8E on #FFFFFF → 3.44:1
///   8.  Badge 11pt        — #FFFFFF on #2F80ED → 3.87:1
///   9.  Error 13pt        — #FF3B30 on #FFFFFF → 3.55:1  (the stock system red)
///   10. Placeholder 17pt  — #8A8A8E on #FFFFFF → 3.44:1  (NOT exempt)
///   11. Text 17pt regular — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   12. Text 18pt regular — #888888 on #FFFFFF → 3.54:1  expect no result
///   13. Subheadline 15pt  — #8A8A8E on #FFFFFF → 3.44:1  expect BB40018
///   14. Text 14pt bold    — #999999 on #FFFFFF → 2.85:1  expect BB40020
///   15. Text box 17pt     — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   16. Text box 24pt     — #888888 on #FFFFFF → 3.54:1  expect no result
///   17. Text field 24pt   — #888888 on #FFFFFF → 3.54:1  expect no result
///   18. Placeholder 17pt  — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   19. Password hint 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   20. Search text 17pt  — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   21. Link in text 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   22. Link 20pt bold    — #888888 on #FFFFFF → 3.54:1  expect no result
///   23. Colored word 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   24. Colored word 24pt — #888888 on #FFFFFF → 3.54:1  expect no result
///   25. Filled button 17pt — #FFFFFF on #2F80ED → 3.87:1  expect BB40018
///   26. Filled button 20pt bold — #FFFFFF on #2F80ED → 3.87:1  expect no result
///   27. Menu button 17pt  — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   28. Picker menu 17pt  — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   29. Picker wheel 22pt — #7B7B7C on #F4F4F5 → 3.85:1  expect no result
///   30. Tab bar item      — #ABABAB on #EBEBEB → 1.93:1  expect BB40018
///   31. Bar title 17pt    — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   32. Toolbar button 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   33. List row 17pt     — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   34. List header 20pt bold — #888888 on #FFFFFF → 3.54:1  expect no result
///   35. Toggle label 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   36. Stepper label 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   37. Date label 17pt   — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   38. Progress label 15pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   39. Icon label 17pt   — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   40. Navigation link 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   41. Expanding section 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   42. Group box title 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   43. Color picker label 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   44. Gauge label 17pt  — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   45. Labeled value 17pt — #888888 on #FFFFFF → 3.54:1  expect BB40018
///   46. Empty state 17pt  — #888888 on #FFFFFF → 3.54:1  expect BB40018
///
/// Scenario 10 is the counterpart to the Pass screen's disabled control. Placeholder text is
/// real text in an active field and carries the full 4.5:1 requirement. It is frequently
/// mistaken for exempt because it looks like a hint, and the stock placeholder colour does not
/// meet AA. A ruleset that exempts placeholders is under-reporting.
struct AccessibleTextContrastPartial: View {

    @State private var email = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // 1. Twenty-two thousandths below the bar, and visually indistinguishable
                    // from the Pass screen's samples. The single most common false negative in
                    // contrast tooling — and unreachable through a pixel sampler, whose own
                    // bias is larger than the margin being tested.
                    contrastCard("Body text at 17pt", size: 17, foreground: "#777777")
                        .srcLine()

                    // 2. Five thousandths below the 3:1 bar for large text: the same rounding
                    // trap at the other threshold.
                    contrastCard("Large headline at 18pt", size: 18, foreground: "#959595")
                        .srcLine()

                    // 3. The bold trap. 13pt bold is NOT large text — WCAG requires 14pt or
                    // larger when bold. A checker that treats any bold text as large applies
                    // 3:1, sees 3.44:1 and passes it; the correct threshold is 4.5:1.
                    contrastCard("Bold, but only 13pt", size: 13, foreground: "#8A8A8E")
                        .srcLine()

                    // 4. A very common brand blue. 3.87:1 with white passes as large text and
                    // fails as normal, so the same button is compliant with a 20pt title and
                    // non-compliant with a 17pt one. Interactive, so the strict bar applies.
                    Button {
                        // Intentionally does nothing: this screen is about the title's colour.
                    } label: {
                        cardBody("Continue", size: 17,
                                 foreground: "#FFFFFF", background: "#2F80ED")
                    }
                    .srcLine()

                    // 5. The classic "grey it out because it is less important" failure. Small
                    // text has no exemption.
                    contrastCard("Last updated 3 minutes ago", size: 13, foreground: "#8A8A8E")
                        .srcLine()

                    // 6. Same colour on a cell subtitle, where secondary styling is the norm.
                    contrastCard("Arriving Thursday, 14 March", size: 15, foreground: "#8A8A8E")
                        .srcLine()

                    // 7. Uppercase is not a size: a section header at 13pt is normal text.
                    contrastCard("CONNECTIVITY", size: 13, foreground: "#8A8A8E")
                        .srcLine()

                    // 8. A badge at 11pt on a mid-tone tint. Needs 4.5:1 and does not reach it.
                    contrastCard("3 NEW", size: 11,
                                 foreground: "#FFFFFF", background: "#2F80ED")
                        .srcLine()

                    // 9. The stock system red against white is 3.55:1. Error text is the worst
                    // possible place for a marginal ratio.
                    contrastCard("Enter a valid email address", size: 13, foreground: "#FF3B30")
                        .srcLine()

                    // 10. A real TextField rather than a Text, so the placeholder is the
                    // system's own and the row tests what the rule does with a field that has
                    // no value yet — the state a form is in when the user first sees it.
                    TextField("", text: $email, prompt:
                        Text("Email address").foregroundColor(Color(hex: "#8A8A8E"))
                    )
                    .font(.system(size: 17, weight: .heavy))
                    .foregroundColor(Color(hex: "#3D3D3D"))
                    .padding(10)
                    .frame(maxWidth: 300, alignment: .leading)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 11 and 12 are one pair: the same color, one point apart.
                    // 11. Expect BB40018. 17pt is one point too small to be large text, so it needs
                    // 4.5:1 and fails.
                    contrastCard("Seventeen points is standard text", size: 17, weight: .regular,
                                 foreground: "#888888")
                        .srcLine()

                    // 12. Expect no result. 18pt is large text, so 3.54:1 passes. This is the only one
                    // of the four that must NOT be reported.
                    contrastCard("Eighteen points is large text", size: 18, weight: .regular,
                                 foreground: "#888888")
                        .srcLine()

                    // 13. Expect BB40018. The subheadline style is 15pt regular.
                    // This is standard text, so 3.44:1 fails.
                    Text("Subheadline style is small")
                        .font(.subheadline)
                        .foregroundColor(Color(hex: "#8A8A8E"))
                        .padding(10)
                        .frame(maxWidth: 300, alignment: .leading)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 14. Expect BB40020. 14pt bold is large text and needs 3:1. 2.85:1 is just below.
                    contrastCard("Fourteen points bold is large text", size: 14, weight: .bold,
                                 foreground: "#999999")
                        .srcLine()

                    // 15. Expect BB40018. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Delivery notes")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextEditor(text: .constant("Leave the parcel with a neighbor"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .frame(height: 60)
                            .accessibilityLabel("Delivery notes")
                            .srcLine()
                    }

                    // 16. Expect no result. The same text box with large text.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Message to driver")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextEditor(text: .constant("Call me on arrival"))
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .frame(height: 72)
                            .accessibilityLabel("Message to driver")
                            .srcLine()
                    }

                    // 17. Expect no result. Large text that the user typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Postal code")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextField("Postal code", text: .constant("90210"))
                            .textContentType(.postalCode)
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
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
                        TextField("City", text: .constant(""), prompt: Text("City or town").foregroundColor(Color(hex: "#888888")))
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
                        SecureField("New password", text: .constant(""), prompt: Text("At least 12 characters").foregroundColor(Color(hex: "#888888")))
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
                                .foregroundColor(Color(hex: "#888888"))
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
                        .tint(Color(hex: "#888888"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 22. Expect no result. A link on its own, in large text.
                    Link("Track your order", destination: URL(string: "https://example.com/orders")!)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#888888"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 23. Expect BB40018. Only the last word has this color.
                    Text("Your trial ends \(Text("tomorrow").foregroundColor(Color(hex: "#888888")))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 24. Expect no result. The same in large text.
                    Text("Total \(Text("42 dollars").foregroundColor(Color(hex: "#888888")))")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 25. Expect BB40018. A button in a system style. The style draws the background.
                    Button("Pay now") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(Color(hex: "#2F80ED"))
                        .srcLine()

                    // 26. Expect no result. The same button with a large title.
                    Button("Check out") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(Color(hex: "#2F80ED"))
                        .srcLine()

                    // 27. Expect BB40018. A button that opens a menu.
                    Menu {
                        Button("Newest first") {}
                        Button("Oldest first") {}
                    } label: {
                        Text("Sort by date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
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
                    .tint(Color(hex: "#888888"))
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 29. Expect no result. The rows of a picker wheel. iOS draws a gray band behind the chosen one.
                    Picker("Country", selection: .constant("Canada")) {
                        Text("Canada")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(Color(hex: "#7A7A7A"))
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
                    .tint(Color(hex: "#888888"))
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
                                        .foregroundColor(Color(hex: "#888888"))
                                        .accessibilityAddTraits(.isHeader)
                                }
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button {
                                    } label: {
                                        Text("Archive")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#888888"))
                                    }
                                }
                            }
                    }
                    .frame(height: 120)
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 33. Expect BB40018. A row of a list.
                    // 34. Expect no result. The header above it.
                    List {
                        Section {
                            Text("Home address")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#888888"))
                                .listRowBackground(Color(hex: "#FFFFFF"))
                        } header: {
                            Text("Saved places")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(hex: "#888888"))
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
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 36. Expect BB40018. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of guests")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .accessibilityValue("2")
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 37. Expect BB40018. The label of a date picker. The date itself has no setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Delivery date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 38. Expect BB40018. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Uploading photos")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 39. Expect BB40018. Text with an icon beside it.
                    Label {
                        Text("Downloads")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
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
                                .foregroundColor(Color(hex: "#888888"))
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
                            .foregroundColor(Color(hex: "#888888"))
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
                            .foregroundColor(Color(hex: "#888888"))
                            .srcLine()
                    }
                    .backgroundStyle(Color(hex: "#FFFFFF"))

                    // 43. Expect BB40018. The label of a color picker.
                    ColorPicker(selection: .constant(Color(hex: "#0B5FA5"))) {
                        Text("Card color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 44. Expect BB40018. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Battery level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .gaugeStyle(.linearCapacity)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 45. Expect BB40018. The value beside a label. The label is dark.
                    LabeledContent {
                        Text("Paid by card")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#888888"))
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
                            .foregroundColor(Color(hex: "#888888"))
                    }
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()
                }
                .padding()
            }
            .navigationTitle("Text Contrast (Partial)")
        }
    }
}

#Preview {
    AccessibleTextContrastPartial()
}
