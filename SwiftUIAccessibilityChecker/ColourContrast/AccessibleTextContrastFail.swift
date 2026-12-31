import SwiftUI

/// TEXT CONTRAST — Fail tier, solid backgrounds (WCAG 1.4.3 AA).
///
/// Every ratio in rows 1 to 46 is below 3:1, which is the floor for LARGE text, so none of them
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
/// CHECKS BY A PERSON: BB40008 and BB40009, rows 47 to 91.
///
/// BB40008 (standard text) and BB40009 (large text) ask a person to check the contrast. The
/// XCTest library and the overlay must ask when a color can change, because then one
/// measurement isn't enough.
///
/// Each of these rows fails on the screen in light mode. Each passes with Increase Contrast or
/// in dark mode, so the result depends on the person's settings.
///
/// The products may also report the failure that they measure (BB40018 or BB40020).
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
///   47. Text 17pt                       #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   48. Text 24pt                       #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   49. Text 14pt bold                  #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   50. Text 13pt bold                  #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   51. Text 18pt                       #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   52. Second line 15pt                #8A8A8E on #FFFFFF, 3.44:1      expect BB40008
///   53. Error text 17pt                 #FF383C on #FFFFFF, 3.57:1      expect BB40008
///   54. Light and dark pair 17pt        #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   55. Status color 17pt               #FF383C on #FFFFFF, 3.57:1      expect BB40008
///   56. System background 17pt          #8A8A8E on #F2F2F7, 3.08:1      expect BB40008
///   57. White on a system color 17pt    #FFFFFF on #FF8D28, 2.31:1      expect BB40008
///   58. Title style 28pt                #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   59. Body style 17pt                 #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   60. Text box 17pt                   #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   61. Text box 24pt                   #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   62. Text field 24pt                 #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   63. Placeholder 17pt                #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   64. Password hint 17pt              #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   65. Search text 17pt                #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   66. Link in text 17pt               #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   67. Link 20pt bold                  #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   68. Colored word 17pt               #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   69. Colored word 24pt               #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   70. Filled button 17pt              #FFFFFF on #FF8D28, 2.31:1      expect BB40008
///   71. Filled button 20pt bold         #FFFFFF on #FF8D28, 2.31:1      expect BB40009
///   72. Menu button 17pt                #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   73. Picker menu 17pt                #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   74. Picker wheel 22pt               #F48C31 on #F4F4F5, 2.21:1      expect BB40009
///   75. Tab bar item                    #86868B on #EBEBEB, 3.04:1      expect BB40008
///   76. Bar text 17pt                   #8D8D92 on #FDFDFD, 3.25:1      expect BB40008
///   77. Toolbar button 17pt             #8D8D92 on #FDFDFD, 3.25:1      expect BB40008
///   78. List row 17pt                   #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   79. List header 20pt bold           #FF8D28 on #FFFFFF, 2.31:1      expect BB40009
///   80. Toggle label 17pt               #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   81. Stepper label 17pt              #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   82. Date label 17pt                 #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   83. Progress label 15pt             #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   84. Icon label 17pt                 #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   85. Navigation link 17pt            #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   86. Expanding section 17pt          #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   87. Group box title 17pt            #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   88. Color picker label 17pt         #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   89. Gauge label 17pt                #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   90. Labeled value 17pt              #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///   91. Empty state 17pt                #8E8E93 on #FFFFFF, 3.26:1      expect BB40008
///
/// Not here, because SwiftUI has no setting for the color: the text of `.searchable`, of a
/// segmented picker, of the tabs that aren't selected, of a date, and of an alert.
///
/// TEXT THAT PASSES: BB40022 and BB40024, rows 11 to 121.
///
/// BB40022 (large text) and BB40024 (standard text) say that the contrast is sufficient. They
/// are passed checks, not problems. Large text is at least 18pt, or at least 14pt and bold, and
/// needs 3:1. Standard text needs 4.5:1.
///
/// The XCTest library and the overlay number these two checks BB40522 and BB40524.
///
/// The text that a row tests may not get one of these two IDs, because a passed check would
/// hide the problem. That includes rows 1 to 91.
///
/// Every text below is under both limits, so it needs the ID of a problem.
///
/// Rows 92 to 101 set the size in different ways. Rows 102 to 121 show each component in the
/// size that it doesn't have in rows 15 to 46. The tab bar, the picker menu, and the navigation
/// bar aren't there: SwiftUI has no setting for the text size of a tab, iOS always shows the
/// value of a picker menu at 17pt, and the bar at the top of the screen has no room for more
/// buttons.
///
/// Each row tests one text. The others, such as the label of a field, the dark message of an
/// empty screen, or the name beside a value, pass and aren't part of the test.
///
/// Rows for BB40022 and BB40024 (30 new):
///   92. Text 17pt                  #A6A6A6 on #FFFFFF, 2.43:1    expect BB40018
///   93. Text 18pt                  #A6A6A6 on #FFFFFF, 2.43:1    expect BB40020
///   94. Text 13pt bold             #A6A6A6 on #FFFFFF, 2.43:1    expect BB40018
///   95. Text 14pt bold             #A6A6A6 on #FFFFFF, 2.43:1    expect BB40020
///   96. Text 14pt heavy            #A6A6A6 on #FFFFFF, 2.43:1    expect BB40020
///   97. Body style 17pt            #A6A6A6 on #FFFFFF, 2.43:1    expect BB40018
///   98. Title style 28pt           #A6A6A6 on #FFFFFF, 2.43:1    expect BB40020
///   99. Custom font 18pt           #A6A6A6 on #FFFFFF, 2.43:1    expect BB40020
///   100. Light on dark 17pt         #5A5A5E on #1C1C1E, 2.48:1    expect BB40018
///   101. Light on dark 24pt         #5A5A5E on #1C1C1E, 2.48:1    expect BB40020
///   102. Placeholder 24pt           #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   103. Password hint 24pt         #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   104. Search text 20pt           #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   105. Link in text 24pt          #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   106. Link 17pt                  #B4B4B4 on #FFFFFF, 2.07:1    expect BB40018
///   107. Menu button 20pt bold      #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   108. List row 24pt              #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   109. List header 13pt           #B4B4B4 on #FFFFFF, 2.07:1    expect BB40018
///   110. Toggle label 20pt          #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   111. Stepper label 20pt         #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   112. Date label 20pt            #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   113. Progress label 20pt        #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   114. Icon label 20pt            #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   115. Navigation link 20pt       #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   116. Expanding section 20pt     #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   117. Group box title 20pt bold  #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   118. Color picker label 20pt    #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   119. Gauge label 20pt           #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   120. Labeled value 20pt         #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///   121. Empty state 22pt bold      #B4B4B4 on #FFFFFF, 2.07:1    expect BB40020
///
/// Deliberately broken; reference only.
struct AccessibleTextContrastFail: View {

    @State private var themeColor = Color.blue
    /// The app learns this while it runs.
    @State private var daysLate = 2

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

                    // MARK: BB40008 and BB40009: checks by a person

                    // 47. Expect BB40008. A system color. The code doesn't show its value.
                    Text("Your order has shipped")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.gray)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 48. Expect BB40009. The same in large text.
                    Text("Weekend offers")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(.orange)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 49. Expect BB40009. 14pt bold is the smallest size that counts as large text.
                    Text("New arrivals")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.orange)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 50. Expect BB40008. One point smaller, so this is standard text.
                    Text("Ends on Sunday")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.gray)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 51. Expect BB40009. 18pt regular is large text.
                    Text("Free returns")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(.orange)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 52. Expect BB40008. The system color for less important text. Many apps use it.
                    Text("Updated an hour ago")
                        .font(.system(size: 15, weight: .regular))
                        .foregroundStyle(.secondary)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 53. Expect BB40008. The system red.
                    Text("Card was declined")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.red)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 54. Expect BB40008. One system color for light mode and one for dark mode. Neither
                    // stands out enough.
                    Text("Delivery by noon")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(uiColor: UIColor { traits in
                            traits.userInterfaceStyle == .dark ? .systemGray3 : .systemGray
                        }))
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 55. Expect BB40008. The app chooses the color while it runs.
                    Text("Payment is late")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(daysLate > 0 ? .red : .green)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 56. Expect BB40008. The text color is fixed, but the background changes in dark mode.
                    Text("Pick up in store")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#8A8A8E"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 57. Expect BB40008. White is fixed, but the background isn't.
                    Text("Only two left")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .background(Color.orange)
                        .srcLine()

                    // 58. Expect BB40009. The title style is large text at every text size setting.
                    Text("Summer sale")
                        .font(.title)
                        .foregroundColor(.orange)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 59. Expect BB40008. The body style is standard text at the default text size.
                    Text("See store hours")
                        .font(.body)
                        .foregroundColor(.gray)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 60. Expect BB40008. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Gift message")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextEditor(text: .constant("Happy birthday to you both"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .frame(height: 60)
                            .accessibilityLabel("Gift message")
                            .srcLine()
                    }

                    // 61. Expect BB40009. The same text box with large text.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Card greeting")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextEditor(text: .constant("See you very soon"))
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(.orange)
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .frame(height: 72)
                            .accessibilityLabel("Card greeting")
                            .srcLine()
                    }

                    // 62. Expect BB40009. Large text that the user typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Phone number")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextField("Phone number", text: .constant("555 0100"))
                            .textContentType(.postalCode)
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(.orange)
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .srcLine()
                    }

                    // 63. Expect BB40008. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Company")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextField("Company", text: .constant(""), prompt: Text("Company name").foregroundColor(.gray))
                            .textContentType(.addressCity)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .srcLine()
                    }

                    // 64. Expect BB40008. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Repeat password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        SecureField("Repeat password", text: .constant(""), prompt: Text("Same password again").foregroundColor(.gray))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .srcLine()
                    }

                    // 65. Expect BB40008. The search text. `.searchable` has no setting for its color, so apps
                    // that change it build the field like this.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Search stores")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(Color(hex: "#3D3D3D"))
                                .accessibilityHidden(true)
                            TextField("Search stores", text: .constant("Flower shops"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.gray)
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(hex: "#FFFFFF"))
                        .border(.primary)
                    }

                    // 66. Expect BB40008. Only the link has this color. The rest of the sentence is dark.
                    Text("Read the [returns policy](https://example.com/returns) first.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .tint(.gray)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 67. Expect BB40009. A link on its own, in large text.
                    Link("Change your order", destination: URL(string: "https://example.com/change-order")!)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.orange)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 68. Expect BB40008. Only the last word has this color.
                    Text("Your offer ends \(Text("Thursday").foregroundColor(.gray))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 69. Expect BB40009. The same in large text.
                    Text("Save \(Text("15 dollars").foregroundColor(.orange))")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 70. Expect BB40008. A button in a system style. The style draws the background.
                    Button("Book now") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .tint(.orange)
                        .srcLine()

                    // 71. Expect BB40009. The same button with a large title.
                    Button("Join today") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .tint(.orange)
                        .srcLine()

                    // 72. Expect BB40008. A button that opens a menu.
                    Menu {
                        Button("Lowest first") {}
                        Button("Highest first") {}
                    } label: {
                        Text("Sort by price")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 73. Expect BB40008. The value of a picker in the menu style.
                    // `.segmented` has no setting for its text color.
                    Picker("Frame", selection: .constant("Wooden")) {
                        Text("Wooden").tag("Wooden")
                        Text("Metal").tag("Metal")
                    }
                    .pickerStyle(.menu)
                    .tint(.gray)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 74. Expect BB40009. The rows of a picker wheel. iOS draws a gray band behind the chosen one.
                    Picker("Language", selection: .constant("Spanish")) {
                        Text("Spanish")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(.orange)
                            .tag("Spanish")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 75. Expect BB40008. The title of the selected tab. SwiftUI has no setting for the others.
                    TabView {
                        Text("Good morning")
                            .foregroundColor(.primary)
                            .tabItem { Label("Feed", systemImage: "newspaper") }
                        Text("No alerts yet")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .tabItem { Label("Alerts", systemImage: "bell") }
                    }
                    .tint(.gray)
                    .frame(height: 160)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 76. Expect BB40008. A text in the navigation bar.
                    // 77. Expect BB40008. A text button in it.
                    // SwiftUI moves both to the bar at the top of the screen. It can show only one title, and
                    // row 31 has it, so they are on the left.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Text("Cart")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.gray)
                                }
                                ToolbarItem(placement: .topBarLeading) {
                                    Button {
                                    } label: {
                                        Text("Edit")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(.gray)
                                    }
                                }
                            }
                    }
                    .frame(height: 120)
                    .srcLine()

                    // 78. Expect BB40008. A row of a list.
                    // 79. Expect BB40009. The header above it.
                    List {
                        Section {
                            Text("Paris in spring")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.gray)
                                .listRowBackground(Color(hex: "#FFFFFF"))
                        } header: {
                            Text("Recent trips")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.orange)
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color(hex: "#FFFFFF"))
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .srcLine()

                    // 80. Expect BB40008. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Price alerts")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 81. Expect BB40008. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of rooms")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .accessibilityValue("2")
                    .srcLine()

                    // 82. Expect BB40008. The label of a date picker. The date itself has no setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Return date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 83. Expect BB40008. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Saving changes")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 84. Expect BB40008. Text with an icon beside it.
                    Label {
                        Text("Favorites")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    } icon: {
                        Image(systemName: "heart")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 85. Expect BB40008. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Message details")
                        } label: {
                            Text("See all messages")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()
                    }
                    .frame(height: 100)

                    // 86. Expect BB40008. The label of an expanding section.
                    DisclosureGroup {
                        Text("Open until 8 pm")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } label: {
                        Text("Opening hours")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 87. Expect BB40008. The title of a group box.
                    GroupBox {
                        Text("3 guests")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } label: {
                        Text("Your booking")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                            .srcLine()
                    }
                    .backgroundStyle(Color(hex: "#FFFFFF"))

                    // 88. Expect BB40008. The label of a color picker.
                    // iOS names every color picker "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $themeColor) {
                        Text("Theme color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 89. Expect BB40008. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Storage used")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .gaugeStyle(.linearCapacity)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 90. Expect BB40008. The value beside a label. The label is dark.
                    LabeledContent {
                        Text("Ready at noon")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    } label: {
                        Text("Pickup")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    }
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 91. Expect BB40008. The message of an empty screen. Its title is dark.
                    ContentUnavailableView {
                        Text("No photos yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                    } description: {
                        Text("Your photos appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // Rows 92 to 121, in the struct below.
                    TextSizeRows()
                }
                .padding()
            }
            .navigationTitle("Text Contrast (Fail)")
        }
    }
}

// MARK: - BB40022 and BB40024: text that passes

/// Rows 92 to 121. Each case has the same text and size on the Pass, Partial, and Fail
/// screens. Only the color differs.
private struct TextSizeRows: View {
    var body: some View {
        // 92. Expect BB40018. Standard text needs 4.5:1.
        Text("The pool closes at ten")
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 93. Expect BB40020. From 18pt, text is large and needs only 3:1.
        Text("Class timetable")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 94. Expect BB40018. Bold text is large from 14pt. This is one point smaller.
        Text("Towels are free")
            .font(.system(size: 13, weight: .bold))
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 95. Expect BB40020. The smallest bold text that is large.
        Text("Open on holidays")
            .font(.system(size: 14, weight: .bold))
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 96. Expect BB40020. Heavy is bolder than bold, so 14pt is large text.
        Text("Beginners are welcome")
            .font(.system(size: 14, weight: .heavy))
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 97. Expect BB40018. The size comes from a text style.
        Text("Bring your own mat")
            .font(.body)
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 98. Expect BB40020. The size comes from a text style.
        Text("Winter course")
            .font(.title)
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 99. Expect BB40020. A font from its name and size.
        Text("Swim with us")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(Color(hex: "#A6A6A6"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 100. Expect BB40018. The background is darker than the text.
        Text("Lights go off at eleven")
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#5A5A5E"))
            .background(Color(hex: "#1C1C1E"))
            .srcLine()

        // 101. Expect BB40020. The background is darker than the text.
        Text("Night session")
            .font(.system(size: 24, weight: .regular))
            .foregroundColor(Color(hex: "#5A5A5E"))
            .background(Color(hex: "#1C1C1E"))
            .srcLine()

        // MARK: BB40022 and BB40024: the other components that show text

        // 102. Expect BB40020. The hint of an empty field takes the size of the field.
        VStack(alignment: .leading, spacing: 4) {
            Text("First name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("First name", text: .constant(""), prompt: Text("As on your card").foregroundColor(Color(hex: "#B4B4B4")))
                .textContentType(.givenName)
                .font(.system(size: 24, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(Color(hex: "#767676"))
                .srcLine()
        }

        // 103. Expect BB40020. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Club password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Club password", text: .constant(""), prompt: Text("Your password").foregroundColor(Color(hex: "#B4B4B4")))
                .textContentType(.password)
                .font(.system(size: 24, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(Color(hex: "#767676"))
                .srcLine()
        }

        // 104. Expect BB40020. The search text. `.searchable` has no setting for its color, so apps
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
                    .foregroundColor(Color(hex: "#B4B4B4"))
                    .srcLine()
            }
            .padding(8)
            .background(Color(hex: "#FFFFFF"))
            .border(Color(hex: "#767676"))
        }

        // 105. Expect BB40020. Only the link has this color. The rest of the sentence is dark.
        Text("See the [house rules](https://example.com/rules) first.")
            .font(.system(size: 24, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D"))
            .tint(Color(hex: "#B4B4B4"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 106. Expect BB40018. A link on its own, in standard text.
        Link("Find a club near you", destination: URL(string: "https://example.com/clubs")!)
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#B4B4B4"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 107. Expect BB40020. A button that opens a menu.
        Menu {
            Button("Easy") {}
            Button("Hard") {}
        } label: {
            Text("Choose a level")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(hex: "#B4B4B4"))
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 108. Expect BB40020. A row of a list.
        // 109. Expect BB40018. The header above it.
        List {
            Section {
                Text("Stretching")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(Color(hex: "#B4B4B4"))
                    .listRowBackground(Color(hex: "#FFFFFF"))
            } header: {
                Text("Before you start")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(Color(hex: "#B4B4B4"))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
            }
        }
        .listStyle(.plain)
        .scrollDisabled(true)
        .frame(height: 130)
        .environment(\.colorScheme, .light)
        .srcLine()

        // 110. Expect BB40020. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Daily reminder")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 111. Expect BB40020. The label of a stepper.
        Stepper(value: .constant(3), in: 1...9) {
            Text("Laps per day")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .background(Color(hex: "#FFFFFF"))
        .accessibilityValue("3")
        .environment(\.colorScheme, .light)
        .srcLine()

        // 112. Expect BB40020. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Start date")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .background(Color(hex: "#FFFFFF"))
        .environment(\.colorScheme, .light)
        .srcLine()

        // 113. Expect BB40020. The label of a progress bar.
        ProgressView(value: 0.6) {
            Text("Loading your plan")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 114. Expect BB40020. Text with an icon beside it.
        Label {
            Text("Water fountain")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        } icon: {
            Image(systemName: "drop")
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 115. Expect BB40020. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Course details")
            } label: {
                Text("See all courses")
                    .font(.system(size: 20, weight: .regular))
                    .foregroundColor(Color(hex: "#B4B4B4"))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()
        }
        .frame(height: 100)
        .environment(\.colorScheme, .light)

        // 116. Expect BB40020. The label of an expanding section.
        DisclosureGroup {
            Text("Towel and locker")
                .foregroundColor(Color(hex: "#3D3D3D"))
        } label: {
            Text("What is included")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 117. Expect BB40020. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your coach")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(hex: "#B4B4B4"))
                .srcLine()
        }
        .backgroundStyle(Color(hex: "#FFFFFF"))

        // 118. Expect BB40020. The label of a color picker. Combined with its label, it has a name
        // of its own.
        ColorPicker(selection: .constant(Color(hex: "#0B5FA5"))) {
            Text("Shirt color")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .background(Color(hex: "#FFFFFF"))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 119. Expect BB40020. The label of a gauge.
        Gauge(value: 0.6) {
            Text("Heart rate")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        }
        .gaugeStyle(.linearCapacity)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 120. Expect BB40020. The value beside a label. The label is dark.
        LabeledContent {
            Text("At the front desk")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#B4B4B4"))
        } label: {
            Text("Keys")
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 121. Expect BB40020. The title of an empty screen. Its message is dark.
        ContentUnavailableView {
            Text("No workouts yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(hex: "#B4B4B4"))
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

#Preview {
    AccessibleTextContrastFail()
}
