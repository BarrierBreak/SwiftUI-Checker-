import SwiftUI

/// TEXT CONTRAST — Pass tier, solid backgrounds (WCAG 1.4.3 AA).
///
/// The UIKit twin of this screen reads `textColor` and the composited background off real
/// views, so its ratios are exact and WCAG's large-vs-normal classification is a fact about
/// the font. SwiftUI hands the rule neither. It screenshots the window, crops each element's
/// frame, clusters the pixels into a light group and a dark group, and infers "large text"
/// from the element's frame HEIGHT — so two things behave differently here and both change
/// what a fixture can honestly claim:
///
///   • THE RATIO IS SAMPLED, NOT COMPUTED. The sampler takes the lightest fifth of the dark
///     cluster as the foreground, which biases a measured ratio below its true value by an
///     amount that depends on the glyph, the size and the weight. A control at 4.6:1 would
///     read as a pass sometimes and a failure other times.
///   • THE THRESHOLD IS GUESSED FROM LAYOUT. `.padding(10)` around 17pt text makes the frame
///     about 41pt tall, which clears the 22pt large-text guess, so the same card is judged
///     against 3:1 rather than 4.5:1 purely because of its padding.
///
/// So this screen does not try to reproduce the UIKit screen's narrow margins. Rows 1 to 12
/// clear 4.5:1 with room to spare, which means the verdict is a pass under BOTH
/// thresholds and does not depend on which one the height heuristic picks. The narrow cases
/// stay on the UIKit screen, where they can be measured exactly.
///
/// Rows 11 to 14 test the two rules by ID: BB40018 (standard text, 4.5:1) and BB40020 (large
/// text, 3:1). Neither ID may be reported on this screen. Rows 13 and 14 sit between the two
/// thresholds on purpose: they pass only when the product knows that the text is large.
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
/// Element-by-element — every ratio computed against the card's own background:
///   1.  Body 17pt         — #595959 on #FFFFFF → 7.00:1
///   2.  Large 18pt        — #595959 on #FFFFFF → 7.00:1
///   3.  Bold 14pt         — #595959 on #FFFFFF → 7.00:1
///   4.  Button title      — #FFFFFF on #0B5FA5 → 6.57:1  (interactive: always 4.5:1)
///   5.  Caption 13pt      — #595959 on #FFFFFF → 7.00:1
///   6.  Cell subtitle     — #666666 on #FFFFFF → 5.74:1
///   7.  Section header    — #595959 on #FFFFFF → 7.00:1
///   8.  Badge 11pt        — #FFFFFF on #1E6B36 → 6.54:1
///   9.  Error 13pt        — #B3261E on #FFFFFF → 6.54:1
///   10. Disabled title    — #FFFFFF on #0B5FA5 → 6.57:1  (see below)
///   11. Typed text 17pt   — #3D3D3D on #FFFFFF → 10.86:1 expect no result
///   12. Light on dark     — #D1D1D6 on #1C1C1E → 11.18:1 expect no result
///   13. Large 24pt        — #8A8A8E on #FFFFFF → 3.44:1  expect no result
///   14. Button 20pt bold  — #FFFFFF on #2F80ED → 3.87:1  expect no result
///   15. Text box 17pt     — #595959 on #FFFFFF → 7.00:1  expect no result
///   16. Text box 24pt     — #8A8A8E on #FFFFFF → 3.44:1  expect no result
///   17. Text field 24pt   — #8A8A8E on #FFFFFF → 3.44:1  expect no result
///   18. Placeholder 17pt  — #595959 on #FFFFFF → 7.00:1  expect no result
///   19. Password hint 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   20. Search text 17pt  — #595959 on #FFFFFF → 7.00:1  expect no result
///   21. Link in text 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   22. Link 20pt bold    — #8A8A8E on #FFFFFF → 3.44:1  expect no result
///   23. Colored word 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   24. Colored word 24pt — #8A8A8E on #FFFFFF → 3.44:1  expect no result
///   25. Filled button 17pt — #FFFFFF on #0B5FA5 → 6.57:1  expect no result
///   26. Filled button 20pt bold — #FFFFFF on #2F80ED → 3.87:1  expect no result
///   27. Menu button 17pt  — #595959 on #FFFFFF → 7.00:1  expect no result
///   28. Picker menu 17pt  — #595959 on #FFFFFF → 7.00:1  expect no result
///   29. Picker wheel 22pt — #707076 on #F4F4F5 → 4.48:1  expect no result
///   30. Tab bar item      — #141416 on #EBEBEB → 15.43:1  expect no result
///   31. Bar title 17pt    — #595959 on #FFFFFF → 7.00:1  expect no result
///   32. Toolbar button 17pt — #1C1C1E on #FFFFFF → 17.01:1  expect no result
///   33. List row 17pt     — #595959 on #FFFFFF → 7.00:1  expect no result
///   34. List header 20pt bold — #8A8A8E on #FFFFFF → 3.44:1  expect no result
///   35. Toggle label 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   36. Stepper label 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   37. Date label 17pt   — #595959 on #FFFFFF → 7.00:1  expect no result
///   38. Progress label 15pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   39. Icon label 17pt   — #595959 on #FFFFFF → 7.00:1  expect no result
///   40. Navigation link 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   41. Expanding section 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   42. Group box title 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   43. Color picker label 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   44. Gauge label 17pt  — #595959 on #FFFFFF → 7.00:1  expect no result
///   45. Labeled value 17pt — #595959 on #FFFFFF → 7.00:1  expect no result
///   46. Empty state 17pt  — #595959 on #FFFFFF → 7.00:1  expect no result
///
/// Scenario 10 is the exemption case, and it behaves differently from its UIKit counterpart.
/// WCAG 1.4.3 exempts text in an inactive control, and UIKit's rule enforces that by skipping
/// disabled `UIControl`s. SwiftUI publishes a disabled button as an accessibility element with
/// the `.notEnabled` trait rather than removing it, and the pixel sampler measures whatever is
/// on screen — so this row IS measured. It is given a passing colour pair deliberately: a
/// disabled control with a low ratio would be reported here, and that report would be a false
/// positive rather than a finding.
///
/// CHECKS BY A PERSON: BB40008 and BB40009, rows 47 to 91.
///
/// BB40008 (standard text) and BB40009 (large text) ask a person to check the contrast. No
/// row below needs that check: the colors are fixed, or they are the system's own pair of
/// text and background, or WCAG 1.4.3 doesn't apply. So the contrast is the same in every
/// mode.
///
/// A check that nobody needs costs time, and people start to ignore the useful ones. An
/// error (BB40018 or BB40020) would be wrong too, because every text passes or doesn't have
/// to.
///
/// In these rows, "expect" says what BB40008 and BB40009 must do.
/// "No result" means that neither of them may report the row.
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40508 and
/// BB40509.
///
/// Rows 60 and up repeat the case for each component that shows text.
///
/// The list shows the colors on the screen in light mode, measured on iOS 27. Where iOS
/// changes a color itself, as in a tab bar, they differ from the ones in the code.
///
/// Rows for BB40008 and BB40009 (45):
///   47. Text 17pt, no color set         #000000 on #FFFFFF, 21.00:1     expect no result
///   48. Text 24pt                       #000000 on #FFFFFF, 21.00:1     expect no result
///   49. Text 14pt bold                  #000000 on #FFFFFF, 21.00:1     expect no result
///   50. Text 13pt bold                  #000000 on #FFFFFF, 21.00:1     expect no result
///   51. Text 18pt                       #000000 on #FFFFFF, 21.00:1     expect no result
///   52. Variable name 15pt              #3D3D3D on #FFFFFF, 10.86:1     expect no result
///   53. Black on white 17pt             #000000 on #FFFFFF, 21.00:1     expect no result
///   54. White on black 17pt             #FFFFFF on #000000, 21.00:1     expect no result
///   55. Border and shadow 17pt          #3D3D3D on #FFFFFF, 10.86:1     expect no result
///   56. Color word in the text 17pt     #3D3D3D on #FFFFFF, 10.86:1     expect no result
///   57. Icon                                                            expect no result
///   58. Divider line                                                    expect no result
///   59. Disabled button 17pt            #8E8E93 on #FFFFFF, 3.26:1      expect no result
///   60. Text box 17pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   61. Text box 24pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   62. Text field 24pt                 #000000 on #FFFFFF, 21.00:1     expect no result
///   63. Placeholder 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   64. Password hint 17pt              #000000 on #FFFFFF, 21.00:1     expect no result
///   65. Search text 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   66. Link in text 17pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   67. Link 20pt bold                  #000000 on #FFFFFF, 21.00:1     expect no result
///   68. Colored word 17pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   69. Colored word 24pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   70. Filled button 17pt              #FFFFFF on #000000, 21.00:1     expect no result
///   71. Filled button 20pt bold         #FFFFFF on #000000, 21.00:1     expect no result
///   72. Menu button 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   73. Picker menu 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   74. Picker wheel 22pt               #0B0B0C on #F4F4F5, 17.90:1     expect no result
///   75. Tab bar item                    #0C0C0C on #EBEBEB, 16.41:1     expect no result
///   76. Bar text 17pt                   #000000 on #FDFDFD, 20.65:1     expect no result
///   77. Toolbar button 17pt             #000000 on #FDFDFD, 20.65:1     expect no result
///   78. List row 17pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   79. List header 20pt bold           #000000 on #FFFFFF, 21.00:1     expect no result
///   80. Toggle label 17pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   81. Stepper label 17pt              #000000 on #FFFFFF, 21.00:1     expect no result
///   82. Date label 17pt                 #000000 on #FFFFFF, 21.00:1     expect no result
///   83. Progress label 15pt             #000000 on #FFFFFF, 21.00:1     expect no result
///   84. Icon label 17pt                 #000000 on #FFFFFF, 21.00:1     expect no result
///   85. Navigation link 17pt            #000000 on #FFFFFF, 21.00:1     expect no result
///   86. Expanding section 17pt          #000000 on #FFFFFF, 21.00:1     expect no result
///   87. Group box title 17pt            #000000 on #FFFFFF, 21.00:1     expect no result
///   88. Color picker label 17pt         #000000 on #FFFFFF, 21.00:1     expect no result
///   89. Gauge label 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   90. Labeled value 17pt              #000000 on #FFFFFF, 21.00:1     expect no result
///   91. Empty state 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///
/// Not here, because SwiftUI has no setting for the color: the text of `.searchable`, of a
/// segmented picker, of the tabs that aren't selected, of a date, and of an alert.
///
/// TEXT THAT PASSES: BB40022 and BB40024, rows 11 to 122.
///
/// BB40022 (large text) and BB40024 (standard text) say that the contrast is sufficient. They
/// are passed checks, not problems. Large text is at least 18pt, or at least 14pt and bold, and
/// needs 3:1. Standard text needs 4.5:1.
///
/// The XCTest library and the overlay number these two checks BB40522 and BB40524.
///
/// Rows 11 to 91 test these two IDs as well. In the lists above, "no result" is about the other
/// IDs. Expect BB40022 for rows 13, 14, 16, 17, 22, 24, 26, 29, 34, 48, 49, 51, 61, 62, 67, 69,
/// 71, 74, and 79. Expect no result for rows 57 to 59: an icon, a line, and a button that
/// nobody can use. Expect BB40024 for all others.
///
/// Every visible text below passes. A product must tell the two sizes apart to choose the right
/// ID.
///
/// Rows 92 to 102 set the size in different ways. Rows 103 to 122 show each component in the
/// size that it doesn't have in rows 15 to 46. The tab bar, the picker menu, and the navigation
/// bar aren't there: SwiftUI has no setting for the text size of a tab, iOS always shows the
/// value of a picker menu at 17pt, and the bar at the top of the screen has no room for more
/// buttons.
///
/// Each row tests one text. The others, such as the label of a field, the dark message of an
/// empty screen, or the name beside a value, pass and aren't part of the test.
///
/// Rows for BB40022 and BB40024 (31 new):
///   92. Text 17pt                  #6E6E73 on #FFFFFF, 5.07:1    expect BB40024
///   93. Text 18pt                  #8A8A8E on #FFFFFF, 3.44:1    expect BB40022
///   94. Text 13pt bold             #6E6E73 on #FFFFFF, 5.07:1    expect BB40024
///   95. Text 14pt bold             #8A8A8E on #FFFFFF, 3.44:1    expect BB40022
///   96. Text 14pt heavy            #8A8A8E on #FFFFFF, 3.44:1    expect BB40022
///   97. Body style 17pt            #6E6E73 on #FFFFFF, 5.07:1    expect BB40024
///   98. Title style 28pt           #8A8A8E on #FFFFFF, 3.44:1    expect BB40022
///   99. Custom font 18pt           #8A8A8E on #FFFFFF, 3.44:1    expect BB40022
///   100. Light on dark 17pt         #8E8E93 on #1C1C1E, 5.22:1    expect BB40024
///   101. Light on dark 24pt         #6C6C70 on #1C1C1E, 3.25:1    expect BB40022
///   102. Invisible text 17pt                                      expect no result
///   103. Placeholder 24pt           #595959 on #FFFFFF, 7.00:1    expect BB40022
///   104. Password hint 24pt         #595959 on #FFFFFF, 7.00:1    expect BB40022
///   105. Search text 20pt           #595959 on #FFFFFF, 7.00:1    expect BB40022
///   106. Link in text 24pt          #595959 on #FFFFFF, 7.00:1    expect BB40022
///   107. Link 17pt                  #595959 on #FFFFFF, 7.00:1    expect BB40024
///   108. Menu button 20pt bold      #595959 on #FFFFFF, 7.00:1    expect BB40022
///   109. List row 24pt              #595959 on #FFFFFF, 7.00:1    expect BB40022
///   110. List header 13pt           #595959 on #FFFFFF, 7.00:1    expect BB40024
///   111. Toggle label 20pt          #595959 on #FFFFFF, 7.00:1    expect BB40022
///   112. Stepper label 20pt         #595959 on #FFFFFF, 7.00:1    expect BB40022
///   113. Date label 20pt            #595959 on #FFFFFF, 7.00:1    expect BB40022
///   114. Progress label 20pt        #595959 on #FFFFFF, 7.00:1    expect BB40022
///   115. Icon label 20pt            #595959 on #FFFFFF, 7.00:1    expect BB40022
///   116. Navigation link 20pt       #595959 on #FFFFFF, 7.00:1    expect BB40022
///   117. Expanding section 20pt     #595959 on #FFFFFF, 7.00:1    expect BB40022
///   118. Group box title 20pt bold  #595959 on #FFFFFF, 7.00:1    expect BB40022
///   119. Color picker label 20pt    #595959 on #FFFFFF, 7.00:1    expect BB40022
///   120. Gauge label 20pt           #595959 on #FFFFFF, 7.00:1    expect BB40022
///   121. Labeled value 20pt         #595959 on #FFFFFF, 7.00:1    expect BB40022
///   122. Empty state 22pt bold      #595959 on #FFFFFF, 7.00:1    expect BB40022
struct AccessibleTextContrastPass: View {

    @State private var themeColor = Color.blue
    /// Text for the second line of a card.
    private let secondary = "Updated an hour ago"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // 1. Body text. Normal text needs 4.5:1; 7.00:1 clears AAA as well.
                    contrastCard("Body text at 17pt", size: 17, foreground: "#595959")
                        .srcLine()

                    // 2. Large text. Whichever threshold the height guess lands on, 7.00:1
                    // is above both, which is the property this whole screen is built on.
                    contrastCard("Large headline at 18pt", size: 18, foreground: "#595959")
                        .srcLine()

                    // 3. Bold 14pt is large text under WCAG. The rule cannot read the weight
                    // here, so this row is about the colour holding up either way.
                    contrastCard("Bold 14pt heading", size: 14, foreground: "#595959")
                        .srcLine()

                    // 4. A tinted button. The ratio is against the button's own fill, not the
                    // page — and an interactive element is always held to the strict 4.5:1,
                    // because a small label inside a 44pt touch target would otherwise measure
                    // as "large" purely because of the tap area.
                    Button {
                        // Intentionally does nothing: this screen is about the title's colour.
                    } label: {
                        cardBody("Continue", size: 17,
                                 foreground: "#FFFFFF", background: "#0B5FA5")
                    }
                    .srcLine()

                    // 5. Small text gets no relaxation — 13pt still needs 4.5:1. Secondary
                    // text is where most real failures live, because "secondary" gets read as
                    // licence to lighten.
                    contrastCard("Last updated 3 minutes ago", size: 13, foreground: "#595959")
                        .srcLine()

                    // 6. 5.74:1 — comfortably past AA, short of the 7:1 AAA bar.
                    contrastCard("Arriving Thursday, 14 March", size: 15, foreground: "#666666")
                        .srcLine()

                    // 7. Uppercase is not a size: this is still normal text.
                    contrastCard("CONNECTIVITY", size: 13, foreground: "#595959")
                        .srcLine()

                    // 8. A badge on a dark green fill. The bright system green most apps reach
                    // for gives 2.22:1 with white — that version is on the Fail screen.
                    contrastCard("3 NEW", size: 11,
                                 foreground: "#FFFFFF", background: "#1E6B36")
                        .srcLine()

                    // 9. A darkened red rather than the system red, which only reaches 3.55:1
                    // against white. Error text is the worst possible place for a near miss,
                    // since it is what the user must read to recover from a mistake.
                    contrastCard("Enter a valid email address", size: 13, foreground: "#B3261E")
                        .srcLine()

                    // 10. Disabled, and measured anyway — see the note in the type comment.
                    Button {
                        // Intentionally does nothing.
                    } label: {
                        cardBody("Save Draft", size: 17,
                                 foreground: "#FFFFFF", background: "#0B5FA5")
                    }
                    .disabled(true)
                    .srcLine()

                    // 11. Expect no result. Text that the user typed, dark enough to pass.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Full name")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextField("Full name", text: .constant("Jane Cooper"))
                            .textContentType(.name)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(10)
                            .frame(maxWidth: 300, alignment: .leading)
                            .background(Color(hex: "#FFFFFF"))
                            .srcLine()
                    }

                    // 12. Expect no result. Light text on a dark panel. A checker that assumes a light
                    // background would report it.
                    contrastCard("Playing on Living Room TV", size: 15, weight: .regular,
                                 foreground: "#D1D1D6", background: "#1C1C1E")
                        .srcLine()

                    // 13. Expect no result. 3.44:1 passes ONLY because 24pt is large text.
                    contrastCard("Order history", size: 24, weight: .regular, foreground: "#8A8A8E")
                        .accessibilityAddTraits(.isHeader)
                        .srcLine()

                    // 14. Expect no result. 3.87:1 passes ONLY because 20pt bold is large text.
                    Button {
                        // Intentionally does nothing: this screen is about the title's color.
                    } label: {
                        cardBody("Get started", size: 20, weight: .bold,
                                 foreground: "#FFFFFF", background: "#2F80ED")
                    }
                    .srcLine()

                    // 15. Expect no result. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Delivery notes")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextEditor(text: .constant("Leave the parcel with a neighbor"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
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
                            .foregroundColor(Color(hex: "#8A8A8E"))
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
                            .foregroundColor(Color(hex: "#8A8A8E"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .srcLine()
                    }

                    // 18. Expect no result. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("City")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        TextField("City", text: .constant(""), prompt: Text("City or town").foregroundColor(Color(hex: "#595959")))
                            .textContentType(.addressCity)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .srcLine()
                    }

                    // 19. Expect no result. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("New password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                        SecureField("New password", text: .constant(""), prompt: Text("At least 12 characters").foregroundColor(Color(hex: "#595959")))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(Color(hex: "#767676"))
                            .srcLine()
                    }

                    // 20. Expect no result. The search text. `.searchable` has no setting for its color, so apps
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
                                .foregroundColor(Color(hex: "#595959"))
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(hex: "#FFFFFF"))
                        .border(Color(hex: "#767676"))
                    }

                    // 21. Expect no result. Only the link has this color. The rest of the sentence is dark.
                    Text("Read our [privacy policy](https://example.com/privacy) first.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .tint(Color(hex: "#595959"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 22. Expect no result. A link on its own, in large text.
                    Link("Track your order", destination: URL(string: "https://example.com/orders")!)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#8A8A8E"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 23. Expect no result. Only the last word has this color.
                    Text("Your trial ends \(Text("tomorrow").foregroundColor(Color(hex: "#595959")))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 24. Expect no result. The same in large text.
                    Text("Total \(Text("42 dollars").foregroundColor(Color(hex: "#8A8A8E")))")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 25. Expect no result. A button in a system style. The style draws the background.
                    Button("Pay now") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(Color(hex: "#0B5FA5"))
                        .srcLine()

                    // 26. Expect no result. The same button with a large title.
                    Button("Check out") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(Color(hex: "#2F80ED"))
                        .srcLine()

                    // 27. Expect no result. A button that opens a menu.
                    Menu {
                        Button("Newest first") {}
                        Button("Oldest first") {}
                    } label: {
                        Text("Sort by date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 28. Expect no result. The value of a picker in the menu style.
                    // `.segmented` has no setting for its text color.
                    Picker("Size", selection: .constant("Medium")) {
                        Text("Medium").tag("Medium")
                        Text("Large").tag("Large")
                    }
                    .pickerStyle(.menu)
                    .tint(Color(hex: "#595959"))
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 29. Expect no result. The rows of a picker wheel. iOS draws a gray band behind the chosen one.
                    Picker("Country", selection: .constant("Canada")) {
                        Text("Canada")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(Color(hex: "#6E6E73"))
                            .tag("Canada")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 30. Expect no result. The title of the selected tab. SwiftUI has no setting for the others.
                    TabView {
                        Text("Welcome back")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .tabItem { Label("Home", systemImage: "house") }
                        Text("No orders yet")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .tabItem { Label("Orders", systemImage: "bag") }
                    }
                    .tint(Color(hex: "#1C1C1E"))
                    .frame(height: 160)
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 31. Expect no result. The title of a navigation bar.
                    // 32. Expect no result. A text button in it.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .principal) {
                                    Text("Account")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(Color(hex: "#595959"))
                                        .accessibilityAddTraits(.isHeader)
                                }
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button {
                                    } label: {
                                        Text("Archive")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#1C1C1E"))
                                    }
                                }
                            }
                    }
                    .frame(height: 120)
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 33. Expect no result. A row of a list.
                    // 34. Expect no result. The header above it.
                    List {
                        Section {
                            Text("Home address")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#595959"))
                                .listRowBackground(Color(hex: "#FFFFFF"))
                        } header: {
                            Text("Saved places")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(hex: "#8A8A8E"))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                        }
                    }
                    .listStyle(.plain)
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 35. Expect no result. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Order updates")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 36. Expect no result. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of guests")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .accessibilityValue("2")
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 37. Expect no result. The label of a date picker. The date itself has no setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Delivery date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .environment(\.colorScheme, .light)
                    .srcLine()

                    // 38. Expect no result. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Uploading photos")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 39. Expect no result. Text with an icon beside it.
                    Label {
                        Text("Downloads")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    } icon: {
                        Image(systemName: "arrow.down.circle")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 40. Expect no result. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Order details")
                        } label: {
                            Text("See all orders")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#595959"))
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()
                    }
                    .frame(height: 100)
                    .environment(\.colorScheme, .light)

                    // 41. Expect no result. The label of an expanding section.
                    DisclosureGroup {
                        Text("Free over 50 dollars")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } label: {
                        Text("Shipping costs")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 42. Expect no result. The title of a group box.
                    GroupBox {
                        Text("2 items")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } label: {
                        Text("Your basket")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                            .srcLine()
                    }
                    .backgroundStyle(Color(hex: "#FFFFFF"))

                    // 43. Expect no result. The label of a color picker.
                    ColorPicker(selection: .constant(Color(hex: "#0B5FA5"))) {
                        Text("Card color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 44. Expect no result. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Battery level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .gaugeStyle(.linearCapacity)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 45. Expect no result. The value beside a label. The label is dark.
                    LabeledContent {
                        Text("Paid by card")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    } label: {
                        Text("Payment")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 46. Expect no result. The message of an empty screen. Its title is dark.
                    ContentUnavailableView {
                        Text("No reviews yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } description: {
                        Text("Your reviews appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // MARK: BB40008 and BB40009: checks by a person

                    // 47. Expect no result. iOS uses black in light mode and white in dark mode.
                    Text("Your order has shipped")
                        .font(.system(size: 17, weight: .regular))
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 48. Expect no result. The system's own pair of text and background. It is 21:1 in both
                    // modes.
                    Text("Weekend offers")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 49. Expect no result. The same pair at the smallest size that counts as large text.
                    Text("New arrivals")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 50. Expect no result. The same pair, one point smaller.
                    Text("Ends on Sunday")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 51. Expect no result. The same pair in 18pt regular.
                    Text("Free returns")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 52. Expect no result. Only the variable has the name of a color. Both colors are
                    // fixed.
                    Text(secondary)
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 53. Expect no result. Black and white never change, so the code shows both colors.
                    Text("Card was approved")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.black)
                        .background(Color.white)
                        .srcLine()

                    // 54. Expect no result. The same, reversed.
                    Text("Delivery by noon")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .background(Color.black)
                        .srcLine()

                    // 55. Expect no result. Only the border and the shadow have these colors. The text has
                    // fixed colors.
                    Text("Payment received")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .padding(8)
                        .background(Color(hex: "#FFFFFF"))
                        .border(Color(hex: "#767676"))
                        .shadow(color: .gray, radius: 1)
                        .srcLine()

                    // 56. Expect no result. The name of the color is only a word in the text. Both colors
                    // are fixed.
                    Text("Pick the gray shirt")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 57. Expect no result. An icon isn't text. Another rule covers it.
                    Image(systemName: "truck.box")
                        .font(.system(size: 28, weight: .regular))
                        .foregroundColor(.gray)
                        .background(Color(hex: "#FFFFFF"))
                        .accessibilityLabel("Delivery truck")
                        .srcLine()

                    // 58. Expect no result. A line isn't text.
                    Color.gray
                        .frame(height: 1)
                        .accessibilityHidden(true)
                        .srcLine()

                    // 59. Expect no result. WCAG 1.4.3 doesn't apply to a control that is turned off.
                    Button("Sold out") {}
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.gray)
                        .background(Color(hex: "#FFFFFF"))
                        .disabled(true)
                        .srcLine()

                    // 60. Expect no result. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Gift message")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextEditor(text: .constant("Happy birthday to you both"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .frame(height: 60)
                            .accessibilityLabel("Gift message")
                            .srcLine()
                    }

                    // 61. Expect no result. The same text box with large text.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Card greeting")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextEditor(text: .constant("See you very soon"))
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(.primary)
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .frame(height: 72)
                            .accessibilityLabel("Card greeting")
                            .srcLine()
                    }

                    // 62. Expect no result. Large text that the user typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Phone number")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextField("Phone number", text: .constant("555 0100"))
                            .textContentType(.postalCode)
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(.primary)
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 63. Expect no result. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Company")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextField("Company", text: .constant(""), prompt: Text("Company name").foregroundColor(.primary))
                            .textContentType(.addressCity)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 64. Expect no result. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Repeat password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        SecureField("Repeat password", text: .constant(""), prompt: Text("Same password again").foregroundColor(.primary))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 65. Expect no result. The search text. `.searchable` has no setting for its color, so apps
                    // that change it build the field like this.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Search stores")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.primary)
                                .accessibilityHidden(true)
                            TextField("Search stores", text: .constant("Flower shops"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.primary)
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(.systemBackground))
                        .border(.primary)
                    }

                    // 66. Expect no result. The link has its own color setting.
                    Text("Read the [returns policy](https://example.com/returns) first.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primary)
                        .tint(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 67. Expect no result. A link on its own, in large text.
                    Link("Change your order", destination: URL(string: "https://example.com/change-order")!)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 68. Expect no result. The last word has its own color setting.
                    Text("Your offer ends \(Text("Thursday").foregroundColor(.primary))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 69. Expect no result. The same in large text.
                    Text("Save \(Text("15 dollars").foregroundColor(.primary))")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(.primary)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 70. Expect no result. A button in a system style. The style draws the background.
                    Button("Book now") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .tint(.black)
                        .srcLine()

                    // 71. Expect no result. The same button with a large title.
                    Button("Join today") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .tint(.black)
                        .srcLine()

                    // 72. Expect no result. A button that opens a menu.
                    Menu {
                        Button("Lowest first") {}
                        Button("Highest first") {}
                    } label: {
                        Text("Sort by price")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .background(Color(.systemBackground))
                    }
                    .srcLine()

                    // 73. Expect no result. The value of a picker in the menu style.
                    // `.segmented` has no setting for its text color.
                    Picker("Frame", selection: .constant("Wooden")) {
                        Text("Wooden").tag("Wooden")
                        Text("Metal").tag("Metal")
                    }
                    .pickerStyle(.menu)
                    .tint(.primary)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 74. Expect no result. The rows of a picker wheel. iOS draws a gray band behind the chosen one.
                    Picker("Language", selection: .constant("Spanish")) {
                        Text("Spanish")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(.primary)
                            .tag("Spanish")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 75. Expect no result. The title of the selected tab. SwiftUI has no setting for the others.
                    TabView {
                        Text("Good morning")
                            .foregroundColor(.primary)
                            .tabItem { Label("Feed", systemImage: "newspaper") }
                        Text("No alerts yet")
                            .foregroundColor(.primary)
                            .tabItem { Label("Alerts", systemImage: "bell") }
                    }
                    .tint(.primary)
                    .frame(height: 160)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 76. Expect no result. A text in the navigation bar.
                    // 77. Expect no result. A text button in it.
                    // SwiftUI moves both to the bar at the top of the screen. It can show only one title, and
                    // row 31 has it, so they are on the left.
                    NavigationStack {
                        Color(.systemBackground)
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Text("Cart")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.primary)
                                }
                                ToolbarItem(placement: .topBarLeading) {
                                    Button {
                                    } label: {
                                        Text("Edit")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(.primary)
                                    }
                                }
                            }
                    }
                    .frame(height: 120)
                    .srcLine()

                    // 78. Expect no result. A row of a list.
                    // 79. Expect no result. The header above it.
                    List {
                        Section {
                            Text("Paris in spring")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.primary)
                                .listRowBackground(Color(.systemBackground))
                        } header: {
                            Text("Recent trips")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.primary)
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color(.systemBackground))
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .srcLine()

                    // 80. Expect no result. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Price alerts")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 81. Expect no result. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of rooms")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .accessibilityValue("2")
                    .srcLine()

                    // 82. Expect no result. The label of a date picker. The date itself has no setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Return date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 83. Expect no result. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Saving changes")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 84. Expect no result. Text with an icon beside it.
                    Label {
                        Text("Favorites")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    } icon: {
                        Image(systemName: "heart")
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 85. Expect no result. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Message details")
                        } label: {
                            Text("See all messages")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.primary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                        .srcLine()
                    }
                    .frame(height: 100)

                    // 86. Expect no result. The label of an expanding section.
                    DisclosureGroup {
                        Text("Open until 8 pm")
                            .foregroundColor(.primary)
                    } label: {
                        Text("Opening hours")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 87. Expect no result. The title of a group box.
                    GroupBox {
                        Text("3 guests")
                            .foregroundColor(.primary)
                    } label: {
                        Text("Your booking")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .srcLine()
                    }
                    .backgroundStyle(Color(.systemBackground))

                    // 88. Expect no result. The label of a color picker.
                    // iOS names every color picker "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $themeColor) {
                        Text("Theme color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 89. Expect no result. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Storage used")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .gaugeStyle(.linearCapacity)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 90. Expect no result. The value beside a label. The label is dark.
                    LabeledContent {
                        Text("Ready at noon")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    } label: {
                        Text("Pickup")
                            .foregroundColor(.primary)
                    }
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 91. Expect no result. The message of an empty screen. Its title is dark.
                    ContentUnavailableView {
                        Text("No photos yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primary)
                    } description: {
                        Text("Your photos appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .frame(height: 120)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // Rows 92 to 122, in the struct below.
                    TextSizeRows()
                }
                .padding()
            }
            .navigationTitle("Text Contrast (Pass)")
        }
    }
}

// MARK: - BB40022 and BB40024: text that passes

/// Rows 92 to 122. Each case has the same text and size on the Pass, Partial, and Fail
/// screens. Only the color differs.
private struct TextSizeRows: View {
    var body: some View {
        // 92. Expect BB40024. Standard text needs 4.5:1.
        Text("The pool closes at ten")
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#6E6E73"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 93. Expect BB40022. From 18pt, text is large and needs only 3:1.
        Text("Class timetable")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#8A8A8E"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 94. Expect BB40024. Bold text is large from 14pt. This is one point smaller.
        Text("Towels are free")
            .font(.system(size: 13, weight: .bold))
            .foregroundColor(Color(hex: "#6E6E73"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 95. Expect BB40022. The smallest bold text that is large.
        Text("Open on holidays")
            .font(.system(size: 14, weight: .bold))
            .foregroundColor(Color(hex: "#8A8A8E"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 96. Expect BB40022. Heavy is bolder than bold, so 14pt is large text.
        Text("Beginners are welcome")
            .font(.system(size: 14, weight: .heavy))
            .foregroundColor(Color(hex: "#8A8A8E"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 97. Expect BB40024. The size comes from a text style.
        Text("Bring your own mat")
            .font(.body)
            .foregroundColor(Color(hex: "#6E6E73"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 98. Expect BB40022. The size comes from a text style.
        Text("Winter course")
            .font(.title)
            .foregroundColor(Color(hex: "#8A8A8E"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 99. Expect BB40022. A font from its name and size.
        Text("Swim with us")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(Color(hex: "#8A8A8E"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 100. Expect BB40024. The background is darker than the text.
        Text("Lights go off at eleven")
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#8E8E93"))
            .background(Color(hex: "#1C1C1E"))
            .srcLine()

        // 101. Expect BB40022. The background is darker than the text.
        Text("Night session")
            .font(.system(size: 24, weight: .regular))
            .foregroundColor(Color(hex: "#6C6C70"))
            .background(Color(hex: "#1C1C1E"))
            .srcLine()

        // 102. Expect no result. Nobody can see this text, so there is nothing to pass.
        Text("Updated by the coach")
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#595959"))
            .background(Color(hex: "#FFFFFF"))
            .opacity(0)
            .srcLine()

        // MARK: BB40022 and BB40024: the other components that show text

        // 103. Expect BB40022. The hint of an empty field takes the size of the field.
        VStack(alignment: .leading, spacing: 4) {
            Text("First name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("First name", text: .constant(""), prompt: Text("As on your card").foregroundColor(Color(hex: "#595959")))
                .textContentType(.givenName)
                .font(.system(size: 24, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(Color(hex: "#767676"))
                .srcLine()
        }

        // 104. Expect BB40022. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Club password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Club password", text: .constant(""), prompt: Text("Your password").foregroundColor(Color(hex: "#595959")))
                .textContentType(.password)
                .font(.system(size: 24, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(Color(hex: "#767676"))
                .srcLine()
        }

        // 105. Expect BB40022. The search text. `.searchable` has no setting for its color, so apps
        // that change it build the field like this.
        VStack(alignment: .leading, spacing: 4) {
            Text("Search classes")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(Color(hex: "#3D3D3D"))
                    .accessibilityHidden(true)
                TextField("Search classes", text: .constant("Yoga for two"))
                    .font(.system(size: 20, weight: .regular))
                    .foregroundColor(Color(hex: "#595959"))
                    .srcLine()
            }
            .padding(8)
            .background(Color(hex: "#FFFFFF"))
            .border(Color(hex: "#767676"))
        }

        // 106. Expect BB40022. Only the link has this color. The rest of the sentence is dark.
        Text("See the [house rules](https://example.com/rules) first.")
            .font(.system(size: 24, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D"))
            .tint(Color(hex: "#595959"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 107. Expect BB40024. A link on its own, in standard text.
        Link("Find a club near you", destination: URL(string: "https://example.com/clubs")!)
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#595959"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 108. Expect BB40022. A button that opens a menu.
        Menu {
            Button("Easy") {}
            Button("Hard") {}
        } label: {
            Text("Choose a level")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(hex: "#595959"))
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 109. Expect BB40022. A row of a list.
        // 110. Expect BB40024. The header above it.
        List {
            Section {
                Text("Stretching")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(Color(hex: "#595959"))
                    .listRowBackground(Color(hex: "#FFFFFF"))
            } header: {
                Text("Before you start")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(Color(hex: "#595959"))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
            }
        }
        .listStyle(.plain)
        .scrollDisabled(true)
        .frame(height: 130)
        .environment(\.colorScheme, .light)
        .srcLine()

        // 111. Expect BB40022. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Daily reminder")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 112. Expect BB40022. The label of a stepper.
        Stepper(value: .constant(3), in: 1...9) {
            Text("Laps per day")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .background(Color(hex: "#FFFFFF"))
        .accessibilityValue("3")
        .environment(\.colorScheme, .light)
        .srcLine()

        // 113. Expect BB40022. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Start date")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .background(Color(hex: "#FFFFFF"))
        .environment(\.colorScheme, .light)
        .srcLine()

        // 114. Expect BB40022. The label of a progress bar.
        ProgressView(value: 0.6) {
            Text("Loading your plan")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 115. Expect BB40022. Text with an icon beside it.
        Label {
            Text("Water fountain")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        } icon: {
            Image(systemName: "drop")
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 116. Expect BB40022. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Course details")
            } label: {
                Text("See all courses")
                    .font(.system(size: 20, weight: .regular))
                    .foregroundColor(Color(hex: "#595959"))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()
        }
        .frame(height: 100)
        .environment(\.colorScheme, .light)

        // 117. Expect BB40022. The label of an expanding section.
        DisclosureGroup {
            Text("Towel and locker")
                .foregroundColor(Color(hex: "#3D3D3D"))
        } label: {
            Text("What is included")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 118. Expect BB40022. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your coach")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(hex: "#595959"))
                .srcLine()
        }
        .backgroundStyle(Color(hex: "#FFFFFF"))

        // 119. Expect BB40022. The label of a color picker. Combined with its label, it has a name
        // of its own.
        ColorPicker(selection: .constant(Color(hex: "#0B5FA5"))) {
            Text("Shirt color")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .background(Color(hex: "#FFFFFF"))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 120. Expect BB40022. The label of a gauge.
        Gauge(value: 0.6) {
            Text("Heart rate")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        }
        .gaugeStyle(.linearCapacity)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 121. Expect BB40022. The value beside a label. The label is dark.
        LabeledContent {
            Text("At the front desk")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#595959"))
        } label: {
            Text("Keys")
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 122. Expect BB40022. The title of an empty screen. Its message is dark.
        ContentUnavailableView {
            Text("No workouts yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(hex: "#595959"))
        } description: {
            Text("Your workouts appear here")
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .frame(height: 120)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()
    }
}

// MARK: - Shared card shapes
// Used by the Partial and Fail tiers too, with different colours passed in, so the only
// difference between the tiers is the values rather than the shape.

/// One sample: text in a known colour on a known opaque background.
///
/// `.padding(10)` and an explicit `.background` are not decoration — they are what makes the
/// element samplable. The crop needs background pixels around the glyphs to cluster against,
/// and a card whose background is inherited from the page gives the sampler the page's colour
/// wherever the element's frame happens to fall.
func contrastCard(
    _ text: String,
    size: CGFloat,
    weight: Font.Weight = .heavy,
    foreground: String,
    background: String = "#FFFFFF"
) -> some View {
    cardBody(text, size: size, weight: weight, foreground: foreground, background: background)
}

/// The card without the `.srcLine()` tag, so a `Button` can wrap it as its own label and the
/// tag can go on the button instead — the button is the accessibility element there, and a tag
/// on its inner text would name a view the report never attributes a finding to.
func cardBody(
    _ text: String,
    size: CGFloat,
    weight: Font.Weight = .heavy,
    foreground: String,
    background: String = "#FFFFFF"
) -> some View {
    Text(text)
        .font(.system(size: size, weight: weight))
        .foregroundColor(Color(hex: foreground))
        .padding(10)
        .frame(maxWidth: 300, alignment: .leading)
        .background(Color(hex: background))
}

extension Color {
    /// Fixed sRGB from a hex string. Deliberately NOT a semantic or system colour, so every
    /// ratio in these fixtures is deterministic and does not shift with the appearance or with
    /// an accessibility setting.
    init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        var value: UInt64 = 0
        Scanner(string: s).scanHexInt64(&value)
        self.init(
            red: Double((value & 0xFF0000) >> 16) / 255,
            green: Double((value & 0x00FF00) >> 8) / 255,
            blue: Double(value & 0x0000FF) / 255
        )
    }
}

#Preview {
    AccessibleTextContrastPass()
}
