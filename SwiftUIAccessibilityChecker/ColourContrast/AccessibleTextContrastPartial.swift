import SwiftUI

/// TEXT CONTRAST — Partial tier, solid backgrounds (WCAG 1.4.3 AA).
///
/// Nothing in rows 1 to 46 is glaringly low contrast. Every sample is readable to most sighted users in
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
///
/// CHECKS BY A PERSON: BB40008 and BB40009, rows 47 to 91.
///
/// BB40008 (standard text) and BB40009 (large text) ask a person to check the contrast. The
/// XCTest library and the overlay must ask when a color can change, because then one
/// measurement isn't enough. These rows pass on the screen in light mode. Rows 47 to 54, and
/// 59 and up, fail in dark mode or with Increase Contrast.
///
/// Rows 55 to 58 look alike, but other rules cover them: text over an image (BB40010 and
/// BB40014) and text with opacity (BB40011 and BB40016).
///
/// In light mode, an error (BB40018 or BB40020) would be wrong on every row.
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
///   47. Text 17pt                       #595959 on #F2F2F7, 6.28:1      expect BB40008
///   48. Text 24pt                       #595959 on #F2F2F7, 6.28:1      expect BB40009
///   49. Text 14pt bold                  #595959 on #F2F2F7, 6.28:1      expect BB40009
///   50. Text 13pt bold                  #595959 on #F2F2F7, 6.28:1      expect BB40008
///   51. Text 18pt                       #595959 on #F2F2F7, 6.28:1      expect BB40009
///   52. System color 17pt               #6155F5 on #FFFFFF, 5.09:1      expect BB40008
///   53. System color on black 17pt      #8E8E93 on #000000, 6.44:1      expect BB40008
///   54. Status color 17pt               #6155F5 on #FFFFFF, 5.09:1      expect BB40008
///   55. Text over an image 17pt         #FFFFFF on #000000, 21.00:1     expect no result
///   56. Text over an image 24pt         #FFFFFF on #000000, 21.00:1     expect no result
///   57. See-through background 17pt     #1C1C1E on #FFF0B3, 14.88:1     expect no result
///   58. See-through background 24pt     #1C1C1E on #FFF0B3, 14.88:1     expect no result
///   59. Body style 17pt                 #595959 on #F2F2F7, 6.28:1      expect BB40008
///   60. Text box 17pt                   #595959 on #F2F2F7, 6.28:1      expect BB40008
///   61. Text box 24pt                   #595959 on #F2F2F7, 6.28:1      expect BB40009
///   62. Text field 24pt                 #595959 on #F2F2F7, 6.28:1      expect BB40009
///   63. Placeholder 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   64. Password hint 17pt              #595959 on #F2F2F7, 6.28:1      expect BB40008
///   65. Search text 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   66. Link in text 17pt               #595959 on #F2F2F7, 6.28:1      expect BB40008
///   67. Link 20pt bold                  #595959 on #F2F2F7, 6.28:1      expect BB40009
///   68. Colored word 17pt               #595959 on #F2F2F7, 6.28:1      expect BB40008
///   69. Colored word 24pt               #595959 on #F2F2F7, 6.28:1      expect BB40009
///   70. Filled button 17pt              #FFFFFF on #6155F5, 5.09:1      expect BB40008
///   71. Filled button 20pt bold         #FFFFFF on #6155F5, 5.09:1      expect BB40009
///   72. Menu button 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   73. Picker menu 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   74. Picker wheel 22pt               #5D5D5E on #E8E8ED, 5.39:1      expect BB40009
///   75. Tab bar item                    #141416 on #EBEBEB, 15.43:1     expect BB40008
///   76. Bar text 17pt                   #595959 on #FDFDFD, 6.89:1      expect BB40008
///   77. Toolbar button 17pt             #1C1C1E on #FDFDFD, 16.73:1     expect BB40008
///   78. List row 17pt                   #595959 on #F2F2F7, 6.28:1      expect BB40008
///   79. List header 20pt bold           #595959 on #F2F2F7, 6.28:1      expect BB40009
///   80. Toggle label 17pt               #595959 on #F2F2F7, 6.28:1      expect BB40008
///   81. Stepper label 17pt              #595959 on #F2F2F7, 6.28:1      expect BB40008
///   82. Date label 17pt                 #595959 on #F2F2F7, 6.28:1      expect BB40008
///   83. Progress label 15pt             #595959 on #F2F2F7, 6.28:1      expect BB40008
///   84. Icon label 17pt                 #595959 on #F2F2F7, 6.28:1      expect BB40008
///   85. Navigation link 17pt            #595959 on #F2F2F7, 6.28:1      expect BB40008
///   86. Expanding section 17pt          #595959 on #F2F2F7, 6.28:1      expect BB40008
///   87. Group box title 17pt            #595959 on #F2F2F7, 6.28:1      expect BB40008
///   88. Color picker label 17pt         #595959 on #F2F2F7, 6.28:1      expect BB40008
///   89. Gauge label 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   90. Labeled value 17pt              #595959 on #F2F2F7, 6.28:1      expect BB40008
///   91. Empty state 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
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
/// Rows 11 to 91 test these two IDs as well. In the lists above, "no result" is about the other
/// IDs. Expect BB40022 for rows 12, 16, 17, 22, 24, 26, 29, and 34. No other row there may get
/// one of them: its text is below the limit, or a person has to check it.
///
/// Every text below is between the two limits. The same color passes as large text and fails as
/// standard text, so only the size decides.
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
///   92. Text 17pt                  #888888 on #FFFFFF, 3.54:1    expect BB40018
///   93. Text 18pt                  #888888 on #FFFFFF, 3.54:1    expect BB40022
///   94. Text 13pt bold             #888888 on #FFFFFF, 3.54:1    expect BB40018
///   95. Text 14pt bold             #888888 on #FFFFFF, 3.54:1    expect BB40022
///   96. Text 14pt heavy            #888888 on #FFFFFF, 3.54:1    expect BB40022
///   97. Body style 17pt            #888888 on #FFFFFF, 3.54:1    expect BB40018
///   98. Title style 28pt           #888888 on #FFFFFF, 3.54:1    expect BB40022
///   99. Custom font 18pt           #888888 on #FFFFFF, 3.54:1    expect BB40022
///   100. Light on dark 17pt         #6C6C70 on #1C1C1E, 3.25:1    expect BB40018
///   101. Light on dark 24pt         #6C6C70 on #1C1C1E, 3.25:1    expect BB40022
///   102. Placeholder 24pt           #888888 on #FFFFFF, 3.54:1    expect BB40022
///   103. Password hint 24pt         #888888 on #FFFFFF, 3.54:1    expect BB40022
///   104. Search text 20pt           #888888 on #FFFFFF, 3.54:1    expect BB40022
///   105. Link in text 24pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   106. Link 17pt                  #888888 on #FFFFFF, 3.54:1    expect BB40018
///   107. Menu button 20pt bold      #888888 on #FFFFFF, 3.54:1    expect BB40022
///   108. List row 24pt              #888888 on #FFFFFF, 3.54:1    expect BB40022
///   109. List header 13pt           #888888 on #FFFFFF, 3.54:1    expect BB40018
///   110. Toggle label 20pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   111. Stepper label 20pt         #888888 on #FFFFFF, 3.54:1    expect BB40022
///   112. Date label 20pt            #888888 on #FFFFFF, 3.54:1    expect BB40022
///   113. Progress label 20pt        #888888 on #FFFFFF, 3.54:1    expect BB40022
///   114. Icon label 20pt            #888888 on #FFFFFF, 3.54:1    expect BB40022
///   115. Navigation link 20pt       #888888 on #FFFFFF, 3.54:1    expect BB40022
///   116. Expanding section 20pt     #888888 on #FFFFFF, 3.54:1    expect BB40022
///   117. Group box title 20pt bold  #888888 on #FFFFFF, 3.54:1    expect BB40022
///   118. Color picker label 20pt    #888888 on #FFFFFF, 3.54:1    expect BB40022
///   119. Gauge label 20pt           #888888 on #FFFFFF, 3.54:1    expect BB40022
///   120. Labeled value 20pt         #888888 on #FFFFFF, 3.54:1    expect BB40022
///   121. Empty state 22pt bold      #888888 on #FFFFFF, 3.54:1    expect BB40022
struct AccessibleTextContrastPartial: View {

    @State private var themeColor = Color.blue
    /// The app learns this while it runs.
    @State private var daysLate = 2
    /// A dark picture with a lighter strip at the bottom, away from the text.
    private let photo = UIGraphicsImageRenderer(size: CGSize(width: 300, height: 80)).image { context in
        UIColor.black.setFill()
        context.fill(CGRect(x: 0, y: 0, width: 300, height: 80))
        UIColor(white: 0.25, alpha: 1).setFill()
        context.fill(CGRect(x: 0, y: 60, width: 300, height: 20))
    }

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

                    // MARK: BB40008 and BB40009: checks by a person

                    // 47. Expect BB40008. Fine in light mode. In dark mode the background turns dark and the
                    // text doesn't.
                    Text("Your order has shipped")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 48. Expect BB40009. The same in large text.
                    Text("Weekend offers")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 49. Expect BB40009. 14pt bold is the smallest size that counts as large text.
                    Text("New arrivals")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 50. Expect BB40008. One point smaller, so this is standard text.
                    Text("Ends on Sunday")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 51. Expect BB40009. 18pt regular is large text.
                    Text("Free returns")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 52. Expect BB40008. This system color is dark enough in light mode, but not in dark
                    // mode.
                    Text("Member since May")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.indigo)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 53. Expect BB40008. Bright enough, until someone turns on Increase Contrast. Then iOS
                    // makes this color darker.
                    Text("You have 40 points")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.gray)
                        .background(Color.black)
                        .srcLine()

                    // 54. Expect BB40008. The app chooses the color while it runs. Both choices are dark
                    // enough in light mode.
                    Text("Payment is late")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(daysLate > 0 ? .indigo : .primary)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 55. Expect no result. BB40010 covers standard text over an image.
                    ZStack {
                        Image(uiImage: photo)
                            .accessibilityHidden(true)
                        Text("Find your next trip")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#FFFFFF"))
                            .srcLine()
                    }

                    // 56. Expect no result. BB40014 covers large text over an image.
                    ZStack {
                        Image(uiImage: photo)
                            .accessibilityHidden(true)
                        Text("New cruises")
                            .font(.system(size: 24, weight: .regular))
                            .foregroundColor(Color(hex: "#FFFFFF"))
                            .srcLine()
                    }

                    // 57. Expect no result. BB40011 covers standard text with opacity.
                    Text("Tip of the day")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .background(Color.yellow.opacity(0.3))
                        .srcLine()

                    // 58. Expect no result. BB40016 covers large text with opacity.
                    Text("Latest news")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .background(Color.yellow.opacity(0.3))
                        .srcLine()

                    // 59. Expect BB40008. The body style is standard text at the default text size.
                    Text("See store hours")
                        .font(.body)
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 60. Expect BB40008. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Gift message")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextEditor(text: .constant("Happy birthday to you both"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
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
                            .foregroundColor(Color(hex: "#595959"))
                            .scrollContentBackground(.hidden)
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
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
                            .foregroundColor(Color(hex: "#595959"))
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 63. Expect BB40008. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Company")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        TextField("Company", text: .constant(""), prompt: Text("Company name").foregroundColor(Color(hex: "#595959")))
                            .textContentType(.addressCity)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 64. Expect BB40008. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Repeat password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.primary)
                        SecureField("Repeat password", text: .constant(""), prompt: Text("Same password again").foregroundColor(Color(hex: "#595959")))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                            .padding(8)
                            .background(Color(.secondarySystemBackground))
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
                                .foregroundColor(.primary)
                                .accessibilityHidden(true)
                            TextField("Search stores", text: .constant("Flower shops"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#595959"))
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(.secondarySystemBackground))
                        .border(.primary)
                    }

                    // 66. Expect BB40008. Only the link has this color. The rest of the sentence is dark.
                    Text("Read the [returns policy](https://example.com/returns) first.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primary)
                        .tint(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 67. Expect BB40009. A link on its own, in large text.
                    Link("Change your order", destination: URL(string: "https://example.com/change-order")!)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#595959"))
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 68. Expect BB40008. Only the last word has this color.
                    Text("Your offer ends \(Text("Thursday").foregroundColor(Color(hex: "#595959")))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primary)
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 69. Expect BB40009. The same in large text.
                    Text("Save \(Text("15 dollars").foregroundColor(Color(hex: "#595959")))")
                        .font(.system(size: 24, weight: .regular))
                        .foregroundColor(.primary)
                        .background(Color(.secondarySystemBackground))
                        .srcLine()

                    // 70. Expect BB40008. A button in a system style. The style draws the background.
                    Button("Book now") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(.indigo)
                        .srcLine()

                    // 71. Expect BB40009. The same button with a large title.
                    Button("Join today") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .tint(.indigo)
                        .srcLine()

                    // 72. Expect BB40008. A button that opens a menu.
                    Menu {
                        Button("Lowest first") {}
                        Button("Highest first") {}
                    } label: {
                        Text("Sort by price")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                            .background(Color(.secondarySystemBackground))
                    }
                    .srcLine()

                    // 73. Expect BB40008. The value of a picker in the menu style.
                    // `.segmented` has no setting for its text color.
                    Picker("Frame", selection: .constant("Wooden")) {
                        Text("Wooden").tag("Wooden")
                        Text("Metal").tag("Metal")
                    }
                    .pickerStyle(.menu)
                    .tint(Color(hex: "#595959"))
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 74. Expect BB40009. The rows of a picker wheel. iOS draws a gray band behind the chosen one.
                    Picker("Language", selection: .constant("Spanish")) {
                        Text("Spanish")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                            .tag("Spanish")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 75. Expect BB40008. The title of the selected tab. SwiftUI has no setting for the others.
                    TabView {
                        Text("Good morning")
                            .foregroundColor(.primary)
                            .tabItem { Label("Feed", systemImage: "newspaper") }
                        Text("No alerts yet")
                            .foregroundColor(.primary)
                            .tabItem { Label("Alerts", systemImage: "bell") }
                    }
                    .tint(Color(hex: "#1C1C1E"))
                    .frame(height: 160)
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 76. Expect BB40008. A text in the navigation bar.
                    // 77. Expect BB40008. A text button in it.
                    // SwiftUI moves both to the bar at the top of the screen. It can show only one title, and
                    // row 31 has it, so they are on the left.
                    NavigationStack {
                        Color(.secondarySystemBackground)
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Text("Cart")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(Color(hex: "#595959"))
                                }
                                ToolbarItem(placement: .topBarLeading) {
                                    Button {
                                    } label: {
                                        Text("Edit")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#1C1C1E"))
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
                                .foregroundColor(Color(hex: "#595959"))
                                .listRowBackground(Color(.secondarySystemBackground))
                        } header: {
                            Text("Recent trips")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(hex: "#595959"))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color(.secondarySystemBackground))
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .srcLine()

                    // 80. Expect BB40008. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Price alerts")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 81. Expect BB40008. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of rooms")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(.secondarySystemBackground))
                    .accessibilityValue("2")
                    .srcLine()

                    // 82. Expect BB40008. The label of a date picker. The date itself has no setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Return date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 83. Expect BB40008. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Saving changes")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 84. Expect BB40008. Text with an icon beside it.
                    Label {
                        Text("Favorites")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    } icon: {
                        Image(systemName: "heart")
                            .foregroundColor(.primary)
                    }
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 85. Expect BB40008. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Message details")
                        } label: {
                            Text("See all messages")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#595959"))
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.secondarySystemBackground))
                        .srcLine()
                    }
                    .frame(height: 100)

                    // 86. Expect BB40008. The label of an expanding section.
                    DisclosureGroup {
                        Text("Open until 8 pm")
                            .foregroundColor(.primary)
                    } label: {
                        Text("Opening hours")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 87. Expect BB40008. The title of a group box.
                    GroupBox {
                        Text("3 guests")
                            .foregroundColor(.primary)
                    } label: {
                        Text("Your booking")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                            .srcLine()
                    }
                    .backgroundStyle(Color(.secondarySystemBackground))

                    // 88. Expect BB40008. The label of a color picker.
                    // iOS names every color picker "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $themeColor) {
                        Text("Theme color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .background(Color(.secondarySystemBackground))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 89. Expect BB40008. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Storage used")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .gaugeStyle(.linearCapacity)
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 90. Expect BB40008. The value beside a label. The label is dark.
                    LabeledContent {
                        Text("Ready at noon")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    } label: {
                        Text("Pickup")
                            .foregroundColor(.primary)
                    }
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // 91. Expect BB40008. The message of an empty screen. Its title is dark.
                    ContentUnavailableView {
                        Text("No photos yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primary)
                    } description: {
                        Text("Your photos appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#595959"))
                    }
                    .frame(height: 120)
                    .background(Color(.secondarySystemBackground))
                    .srcLine()

                    // Rows 92 to 121, in the struct below.
                    TextSizeRows()
                }
                .padding()
            }
            .navigationTitle("Text Contrast (Partial)")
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
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 93. Expect BB40022. From 18pt, text is large and needs only 3:1.
        Text("Class timetable")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 94. Expect BB40018. Bold text is large from 14pt. This is one point smaller.
        Text("Towels are free")
            .font(.system(size: 13, weight: .bold))
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 95. Expect BB40022. The smallest bold text that is large.
        Text("Open on holidays")
            .font(.system(size: 14, weight: .bold))
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 96. Expect BB40022. Heavy is bolder than bold, so 14pt is large text.
        Text("Beginners are welcome")
            .font(.system(size: 14, weight: .heavy))
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 97. Expect BB40018. The size comes from a text style.
        Text("Bring your own mat")
            .font(.body)
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 98. Expect BB40022. The size comes from a text style.
        Text("Winter course")
            .font(.title)
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 99. Expect BB40022. A font from its name and size.
        Text("Swim with us")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 100. Expect BB40018. The background is darker than the text.
        Text("Lights go off at eleven")
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#6C6C70"))
            .background(Color(hex: "#1C1C1E"))
            .srcLine()

        // 101. Expect BB40022. The background is darker than the text.
        Text("Night session")
            .font(.system(size: 24, weight: .regular))
            .foregroundColor(Color(hex: "#6C6C70"))
            .background(Color(hex: "#1C1C1E"))
            .srcLine()

        // MARK: BB40022 and BB40024: the other components that show text

        // 102. Expect BB40022. The hint of an empty field takes the size of the field.
        VStack(alignment: .leading, spacing: 4) {
            Text("First name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("First name", text: .constant(""), prompt: Text("As on your card").foregroundColor(Color(hex: "#888888")))
                .textContentType(.givenName)
                .font(.system(size: 24, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(Color(hex: "#767676"))
                .srcLine()
        }

        // 103. Expect BB40022. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Club password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Club password", text: .constant(""), prompt: Text("Your password").foregroundColor(Color(hex: "#888888")))
                .textContentType(.password)
                .font(.system(size: 24, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(Color(hex: "#767676"))
                .srcLine()
        }

        // 104. Expect BB40022. The search text. `.searchable` has no setting for its color, so apps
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
                    .foregroundColor(Color(hex: "#888888"))
                    .srcLine()
            }
            .padding(8)
            .background(Color(hex: "#FFFFFF"))
            .border(Color(hex: "#767676"))
        }

        // 105. Expect BB40022. Only the link has this color. The rest of the sentence is dark.
        Text("See the [house rules](https://example.com/rules) first.")
            .font(.system(size: 24, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D"))
            .tint(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 106. Expect BB40018. A link on its own, in standard text.
        Link("Find a club near you", destination: URL(string: "https://example.com/clubs")!)
            .font(.system(size: 17, weight: .regular))
            .foregroundColor(Color(hex: "#888888"))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 107. Expect BB40022. A button that opens a menu.
        Menu {
            Button("Easy") {}
            Button("Hard") {}
        } label: {
            Text("Choose a level")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(hex: "#888888"))
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 108. Expect BB40022. A row of a list.
        // 109. Expect BB40018. The header above it.
        List {
            Section {
                Text("Stretching")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(Color(hex: "#888888"))
                    .listRowBackground(Color(hex: "#FFFFFF"))
            } header: {
                Text("Before you start")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(Color(hex: "#888888"))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
            }
        }
        .listStyle(.plain)
        .scrollDisabled(true)
        .frame(height: 130)
        .environment(\.colorScheme, .light)
        .srcLine()

        // 110. Expect BB40022. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Daily reminder")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 111. Expect BB40022. The label of a stepper.
        Stepper(value: .constant(3), in: 1...9) {
            Text("Laps per day")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .background(Color(hex: "#FFFFFF"))
        .accessibilityValue("3")
        .environment(\.colorScheme, .light)
        .srcLine()

        // 112. Expect BB40022. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Start date")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .background(Color(hex: "#FFFFFF"))
        .environment(\.colorScheme, .light)
        .srcLine()

        // 113. Expect BB40022. The label of a progress bar.
        ProgressView(value: 0.6) {
            Text("Loading your plan")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 114. Expect BB40022. Text with an icon beside it.
        Label {
            Text("Water fountain")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        } icon: {
            Image(systemName: "drop")
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 115. Expect BB40022. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Course details")
            } label: {
                Text("See all courses")
                    .font(.system(size: 20, weight: .regular))
                    .foregroundColor(Color(hex: "#888888"))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()
        }
        .frame(height: 100)
        .environment(\.colorScheme, .light)

        // 116. Expect BB40022. The label of an expanding section.
        DisclosureGroup {
            Text("Towel and locker")
                .foregroundColor(Color(hex: "#3D3D3D"))
        } label: {
            Text("What is included")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 117. Expect BB40022. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your coach")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(hex: "#888888"))
                .srcLine()
        }
        .backgroundStyle(Color(hex: "#FFFFFF"))

        // 118. Expect BB40022. The label of a color picker. Combined with its label, it has a name
        // of its own.
        ColorPicker(selection: .constant(Color(hex: "#0B5FA5"))) {
            Text("Shirt color")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .background(Color(hex: "#FFFFFF"))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 119. Expect BB40022. The label of a gauge.
        Gauge(value: 0.6) {
            Text("Heart rate")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        }
        .gaugeStyle(.linearCapacity)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 120. Expect BB40022. The value beside a label. The label is dark.
        LabeledContent {
            Text("At the front desk")
                .font(.system(size: 20, weight: .regular))
                .foregroundColor(Color(hex: "#888888"))
        } label: {
            Text("Keys")
                .foregroundColor(Color(hex: "#3D3D3D"))
        }
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 121. Expect BB40022. The title of an empty screen. Its message is dark.
        ContentUnavailableView {
            Text("No workouts yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(hex: "#888888"))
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
    AccessibleTextContrastPartial()
}
