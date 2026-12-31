import SwiftUI

/// TEXT CONTRAST — Pass tier, composited and adaptive (WCAG 1.4.3 AA).
///
/// The solid-background screens test arithmetic on two known colours. This one tests the
/// harder half of the problem: cases where neither the text colour nor the background colour
/// in the comparison is the one written in the source. Four things break the naive two-colour
/// reading —
///
///   • OPACITY. Text at 0.6 opacity is not its assigned colour; the effective colour is the
///     composite of the text over whatever is behind it.
///   • LAYERING. Translucent backgrounds stack, and the effective background is the result of
///     compositing every layer down to an opaque one, which may be several views up.
///   • VARIABILITY. Gradients, images and materials give text a background that differs across
///     the text's own bounding box, so the ratio has to be taken at the WORST point under the
///     glyphs rather than at the centre or the average.
///   • ADAPTATION. Dark mode, Increase Contrast and Dynamic Type each change the inputs at
///     runtime, so a ratio verified once in one configuration proves nothing about the others.
///
/// **The SwiftUI rule is the right way round on the first three and blind to the fourth**, and
/// that is the single most useful thing this screen and its UIKit twin demonstrate together.
/// The UIKit rule reads `textColor` and walks the view hierarchy compositing `backgroundColor`
/// alpha — so it gets layering right and misses view opacity and materials entirely, because
/// neither is a colour it can read. The SwiftUI rule screenshots the window and clusters the
/// pixels, so opacity, stacked layers, materials and vibrancy are all already composited by the
/// renderer before it ever looks. What no static scan can see is the fourth: a scan runs in ONE
/// appearance at ONE content size with Increase Contrast in ONE state, and rows 8 to 10 exist
/// to mark that boundary rather than to be caught by it.
///
/// Scenarios covered (10), all passing AA in every configuration:
///   1.  Text opacity 0.6      — effective #666666 on #FFFFFF → 5.74:1
///   2.  Background opacity     — #FFFFFF on effective #3E3E40 → 10.67:1
///   3.  Two stacked layers     — #FFFFFF on effective #3E3E40 → 10.67:1
///   4.  Blur material          — #3D3D3D on a light material → ≈9.7:1
///   5.  No secondary style     — an opaque colour on the same material → ≈10.9:1
///   6.  Gradient               — #FFFFFF on #0B5FA5 → #1E6B36 → 6.54:1 worst point
///   7.  Image + 55% scrim      — #FFFFFF on scrimmed #C8D2DC → 6.53:1 worst point
///   8.  Dark mode variant      — #595959 light / #C7C7CC dark → 7.00 / 10.10
///   9.  Increase Contrast      — #595959 normal / #3D3D3D high → 7.00 / 10.86
///   10. Dynamic Type           — sized so it passes as NORMAL text → 5.74:1
///
/// Scenario 10 is the one most likely to be missed. An 18pt label is large text and needs only
/// 3:1 — but at the xSmall content size a scaled 18pt font renders SMALLER than 18pt and
/// becomes normal text needing 4.5:1. The safe approach, used here, is to meet the normal-text
/// threshold so the text is compliant at every content size.
///
/// CHECKS BY A PERSON: BB40010 and BB40011, rows 11 to 92.
///
/// BB40010 (standard text over an image) and BB40011 (standard text with opacity) ask a person to
/// check the contrast. No row below needs that check. The code has an image or an opacity value,
/// but the text is in front of a solid color, or the opacity is 1, or WCAG 1.4.3 doesn't apply.
///
/// A check that nobody needs costs time, and people start to ignore the useful ones. An error
/// (BB40018 or BB40020) would be wrong too, because every text passes or doesn't have to.
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40510 and
/// BB40511.
///
/// Rows 33 to 92 repeat both cases for each component that shows text.
///
/// Not here, because SwiftUI has no setting for the color: the text of `.searchable`, of a
/// segmented picker, of the tabs that aren't selected, of a date, and of an alert.
///
/// Rows for BB40010 and BB40011 (82):
///   11. Solid panel over a photo 17pt               expect no result
///   12. Photo under a solid layer 17pt              expect no result
///   13. Text below a photo 17pt                     expect no result
///   14. Solid box on a photo card 17pt              expect no result
///   15. Gradient line below the text 17pt           expect no result
///   16. Photo beside the text 17pt                  expect no result
///   17. Solid badge on a photo 13pt bold            expect no result
///   18. Hidden photo 17pt                           expect no result
///   19. Unavailable button over a photo 17pt        expect no result
///   20. Text at full opacity 17pt                   expect no result
///   21. Background at full opacity 17pt             expect no result
///   22. Invisible text 17pt                         expect no result
///   23. Solid box on a see-through layer 17pt       expect no result
///   24. See-through line below the text 17pt        expect no result
///   25. Color with full opacity 17pt                expect no result
///   26. See-through icon beside the text 13pt bold  expect no result
///   27. See-through shadow 17pt                     expect no result
///   28. Unavailable button at 40% 17pt              expect no result
///   29. Solid panel over a photo 18pt               expect no result
///   30. Solid panel over a photo 14pt bold          expect no result
///   31. Text at full opacity 18pt                   expect no result
///   32. Text at full opacity 14pt bold              expect no result
///   33. Solid text box 17pt over a photo            expect no result
///   34. Text box 17pt at full opacity               expect no result
///   35. Solid text field 17pt over a photo          expect no result
///   36. Text field 17pt at full opacity             expect no result
///   37. Solid placeholder 17pt over a photo         expect no result
///   38. Placeholder 17pt at full opacity            expect no result
///   39. Solid password hint 17pt over a photo       expect no result
///   40. Password hint 17pt at full opacity          expect no result
///   41. Solid search text 17pt over a photo         expect no result
///   42. Search text 17pt at full opacity            expect no result
///   43. Solid link in text 17pt over a photo        expect no result
///   44. Link in text 17pt at full opacity           expect no result
///   45. Solid link 17pt over a photo                expect no result
///   46. Link 17pt at full opacity                   expect no result
///   47. Solid colored word 17pt over a photo        expect no result
///   48. Colored word 17pt at full opacity           expect no result
///   49. Solid button 17pt over a photo              expect no result
///   50. Button 17pt at full opacity                 expect no result
///   51. Solid filled button 17pt over a photo       expect no result
///   52. Filled button 17pt at full opacity          expect no result
///   53. Solid menu button 17pt over a photo         expect no result
///   54. Menu button 17pt at full opacity            expect no result
///   55. Solid picker menu 17pt over a photo         expect no result
///   56. Picker menu 17pt at full opacity            expect no result
///   57. Solid picker wheel 17pt over a photo        expect no result
///   58. Picker wheel 17pt at full opacity           expect no result
///   59. Solid tab bar item over a photo             expect no result
///   60. Tab bar item at full opacity                expect no result
///   61. Solid bar text 17pt over a photo            expect no result
///   62. Bar text 17pt at full opacity               expect no result
///   63. Solid toolbar button 17pt over a photo      expect no result
///   64. Toolbar button 17pt at full opacity         expect no result
///   65. Solid list row 17pt over a photo            expect no result
///   66. Solid list header 15pt over a photo         expect no result
///   67. List row 17pt at full opacity               expect no result
///   68. List header 15pt at full opacity            expect no result
///   69. Solid toggle label 17pt over a photo        expect no result
///   70. Toggle label 17pt at full opacity           expect no result
///   71. Solid stepper label 17pt over a photo       expect no result
///   72. Stepper label 17pt at full opacity          expect no result
///   73. Solid date label 17pt over a photo          expect no result
///   74. Date label 17pt at full opacity             expect no result
///   75. Solid progress label 15pt over a photo      expect no result
///   76. Progress label 15pt at full opacity         expect no result
///   77. Solid icon label 17pt over a photo          expect no result
///   78. Icon label 17pt at full opacity             expect no result
///   79. Solid navigation link 17pt over a photo     expect no result
///   80. Navigation link 17pt at full opacity        expect no result
///   81. Solid expanding section 17pt over a photo   expect no result
///   82. Expanding section 17pt at full opacity      expect no result
///   83. Solid group box title 17pt over a photo     expect no result
///   84. Group box title 17pt at full opacity        expect no result
///   85. Solid color picker label 17pt over a photo  expect no result
///   86. Color picker label 17pt at full opacity     expect no result
///   87. Solid gauge label 17pt over a photo         expect no result
///   88. Gauge label 17pt at full opacity            expect no result
///   89. Solid labeled value 17pt over a photo       expect no result
///   90. Labeled value 17pt at full opacity          expect no result
///   91. Solid empty state 17pt over a photo         expect no result
///   92. Empty state 17pt at full opacity            expect no result
///
/// CHECKS BY A PERSON, LARGE TEXT: BB40014 and BB40016, rows 29 to 32 and 93 to 164.
///
/// Large text is at least 18pt, or at least 14pt and bold. It needs 3:1 instead of 4.5:1.
///
/// No row below needs BB40014 (large text over an image) or BB40016 (large text with opacity). The
/// text is in front of a solid color, or the opacity is 1, or WCAG 1.4.3 doesn't apply.
///
/// Rows 93 to 112 show other ways to write large text. Rows 113 to 164 repeat both cases for each
/// component that shows text. The tab bar, the picker menu, and the navigation bar aren't there:
/// SwiftUI has no setting for the text size of a tab, iOS always shows the value of a picker menu
/// at 17pt, and SwiftUI moves the buttons of every bar to the one at the top of this screen, where
/// rows 61 to 64 fill the space.
///
/// Rows for BB40014 and BB40016 (72, and rows 29 to 32 above):
///   93. Photo under a solid layer 18pt               expect no result
///   94. Text below a photo 18pt                      expect no result
///   95. Solid box on a photo card 18pt               expect no result
///   96. Gradient line below the text 18pt            expect no result
///   97. Photo beside the text 18pt                   expect no result
///   98. Solid badge on a photo 14pt heavy            expect no result
///   99. Hidden photo 14pt bold                       expect no result
///   100. Solid panel, title style 28pt                expect no result
///   101. Solid panel, custom font 18pt                expect no result
///   102. Unavailable button over a photo 18pt         expect no result
///   103. Background at full opacity 18pt              expect no result
///   104. Invisible text 18pt                          expect no result
///   105. Solid box on a see-through layer 18pt        expect no result
///   106. See-through line below the text 18pt         expect no result
///   107. Color with full opacity 18pt                 expect no result
///   108. See-through icon beside the text 14pt heavy  expect no result
///   109. See-through shadow 14pt bold                 expect no result
///   110. Title style at full opacity 28pt             expect no result
///   111. Custom font at full opacity 18pt             expect no result
///   112. Unavailable button at 40% 18pt               expect no result
///   113. Solid text box 18pt over a photo             expect no result
///   114. Text box 18pt at full opacity                expect no result
///   115. Solid text field 18pt over a photo           expect no result
///   116. Text field 18pt at full opacity              expect no result
///   117. Solid placeholder 18pt over a photo          expect no result
///   118. Placeholder 18pt at full opacity             expect no result
///   119. Solid password hint 18pt over a photo        expect no result
///   120. Password hint 18pt at full opacity           expect no result
///   121. Solid search text 18pt over a photo          expect no result
///   122. Search text 18pt at full opacity             expect no result
///   123. Solid link in text 18pt over a photo         expect no result
///   124. Link in text 18pt at full opacity            expect no result
///   125. Solid link 18pt over a photo                 expect no result
///   126. Link 18pt at full opacity                    expect no result
///   127. Solid colored word 18pt over a photo         expect no result
///   128. Colored word 18pt at full opacity            expect no result
///   129. Solid button 18pt over a photo               expect no result
///   130. Button 18pt at full opacity                  expect no result
///   131. Solid filled button 18pt over a photo        expect no result
///   132. Filled button 18pt at full opacity           expect no result
///   133. Solid menu button 18pt over a photo          expect no result
///   134. Menu button 18pt at full opacity             expect no result
///   135. Solid picker wheel 18pt over a photo         expect no result
///   136. Picker wheel 18pt at full opacity            expect no result
///   137. Solid list row 18pt over a photo             expect no result
///   138. Solid list header 18pt over a photo          expect no result
///   139. List row 18pt at full opacity                expect no result
///   140. List header 18pt at full opacity             expect no result
///   141. Solid toggle label 18pt over a photo         expect no result
///   142. Toggle label 18pt at full opacity            expect no result
///   143. Solid stepper label 18pt over a photo        expect no result
///   144. Stepper label 18pt at full opacity           expect no result
///   145. Solid date label 18pt over a photo           expect no result
///   146. Date label 18pt at full opacity              expect no result
///   147. Solid progress label 18pt over a photo       expect no result
///   148. Progress label 18pt at full opacity          expect no result
///   149. Solid icon label 18pt over a photo           expect no result
///   150. Icon label 18pt at full opacity              expect no result
///   151. Solid navigation link 18pt over a photo      expect no result
///   152. Navigation link 18pt at full opacity         expect no result
///   153. Solid expanding section 18pt over a photo    expect no result
///   154. Expanding section 18pt at full opacity       expect no result
///   155. Solid group box title 18pt over a photo      expect no result
///   156. Group box title 18pt at full opacity         expect no result
///   157. Solid color picker label 18pt over a photo   expect no result
///   158. Color picker label 18pt at full opacity      expect no result
///   159. Solid gauge label 18pt over a photo          expect no result
///   160. Gauge label 18pt at full opacity             expect no result
///   161. Solid labeled value 18pt over a photo        expect no result
///   162. Labeled value 18pt at full opacity           expect no result
///   163. Solid empty state 18pt over a photo          expect no result
///   164. Empty state 18pt at full opacity             expect no result
struct AccessibleTextContrastCompositedPass: View {

    /// Dark trees in front of a light gray sky.
    private let photo = UIGraphicsImageRenderer(size: CGSize(width: 190, height: 45)).image { context in
        UIColor(white: 0.82, alpha: 1).setFill()
        context.fill(CGRect(x: 0, y: 0, width: 190, height: 45))
        UIColor(white: 0.17, alpha: 1).setFill()
        for x in stride(from: 0, to: 190, by: 20) {
            context.fill(CGRect(x: x, y: 0, width: 10, height: 45))
        }
    }
    @State private var sailColor = Color.blue
    @State private var flagColor = Color.red

    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // 1. The assigned colour is pure black, but at 0.6 opacity over white the
                    // effective colour is #666666. Reading the assigned #000000 would report
                    // 21:1 and be wrong by a wide margin; the real ratio is 5.74:1.
                    contrastCard("Text drawn at 60% opacity", size: 17, foreground: "#000000")
                        .opacity(0.6)
                        .srcLine()

                    // 2. The panel is #1C1C1E at 0.85 over white, compositing to #3E3E40.
                    contrastCard("White text on a translucent panel", size: 15,
                                 foreground: "#FFFFFF", background: "#1C1C1E", backgroundOpacity: 0.85)
                        .srcLine()

                    // 3. Two stacked translucent layers. Neither is opaque, so the effective
                    // background is the composite of both over the white page — resolving only
                    // one level up gives the wrong answer.
                    contrastCard("Text over two translucent layers", size: 15,
                                 foreground: "#FFFFFF", background: "#1C1C1E", backgroundOpacity: 0.7)
                        .padding(6)
                        .background(Color(hex: "#1C1C1E").opacity(0.5))
                        .srcLine()

                    // 4. A material resolves to roughly #F2F2F2 over a light page, so the text
                    // colour is chosen against that rather than against the page. The dark grey
                    // used here holds up over any light material.
                    materialCard("Text over a blur material", foreground: Color(hex: "#3D3D3D"))
                        .srcLine()

                    // 5. `.secondary` deliberately reduces contrast to blend text into its
                    // material, which is the opposite of what 1.4.3 asks of primary content.
                    // It is fine for decorative chrome; text that must be read uses a plain
                    // opaque colour instead, which is what this row does.
                    materialCard("Primary text, no secondary style", foreground: Color(hex: "#3D3D3D"))
                        .srcLine()

                    // 6. Both endpoints are dark enough for white text — 6.57:1 at one end and
                    // 6.54:1 at the other — so every point under the glyphs passes. Checking
                    // only the midpoint would be luck.
                    GradientTextCard(text: "White text across a gradient",
                                     from: "#0B5FA5", to: "#1E6B36", textColor: "#FFFFFF")
                        .srcLine()

                    // 7. The image is generated from a known colour so the fixture is
                    // deterministic, and a 55% black scrim sits between it and the text. The
                    // scrim is what makes the ratio predictable — without it, contrast depends
                    // on whatever photo the user uploaded.
                    ScrimmedImageTextCard(text: "Caption over a photo",
                                          imageColor: "#C8D2DC", scrimOpacity: 0.55,
                                          textColor: "#FFFFFF")
                        .srcLine()

                    // 8. Two explicit colours rather than one fixed value, each verified
                    // against its own background: 7.00:1 in light and 10.10:1 in dark. A
                    // single hardcoded grey cannot pass both — the Partial screen has that
                    // version.
                    contrastCard("Adapts to light and dark", size: 17,
                                 foregroundColor: Color(UIColor { traits in
                                     traits.userInterfaceStyle == .dark
                                         ? UIColor(red: 0.78, green: 0.78, blue: 0.80, alpha: 1) // #C7C7CC
                                         : UIColor(red: 0.35, green: 0.35, blue: 0.35, alpha: 1) // #595959
                                 }),
                                 background: "#FFFFFF")
                        .srcLine()

                    // 9. When Increase Contrast is on the system expects content to darken
                    // further. This row reads the environment and does so.
                    contrastCard("Responds to Increase Contrast", size: 15,
                                 foregroundColor: contrast == .increased
                                     ? Color(hex: "#3D3D3D")   // 10.86:1
                                     : Color(hex: "#595959"),  // 7.00:1
                                 background: "#FFFFFF")
                        .srcLine()

                    // 10. The font scales, so its rendered size is not the 17pt in the source.
                    // This colour meets the NORMAL-text threshold, which holds at every content
                    // size — including the small ones where a nominally large font renders
                    // under 18pt.
                    Text("Scales with Dynamic Type, passes at every size")
                        .font(.body)
                        .fontWeight(.heavy)
                        .foregroundColor(Color(hex: "#666666"))
                        .padding(10)
                        .frame(maxWidth: 300, alignment: .leading)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // MARK: Checks by a person: text over an image, BB40010

                    // 11. Expect no result. The text has its own solid background, so the photo
                    // isn't behind it.
                    Text("Boats in the harbor")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 12. Expect no result. A black layer covers the whole photo.
                    Text("An island at noon")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Color.black.opacity(1))
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 13. Expect no result. The photo ends above the text.
                    VStack(alignment: .leading, spacing: 0) {
                        Image(uiImage: photo)
                            .accessibilityHidden(true)
                        Text("The old lighthouse")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .padding(6)
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 14. Expect no result. The photo is behind the card, but the box around the
                    // text is solid.
                    ZStack {
                        Image(uiImage: photo)
                            .accessibilityHidden(true)
                        VStack {
                            Text("Morning at the market")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#1C1C1E"))
                        }
                        .padding(12)
                        .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 15. Expect no result. The gradient is only a thin line below the text.
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Colors of the sunset")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .padding(6)
                            .background(Color(hex: "#FFFFFF"))
                        LinearGradient(
                            colors: [Color(hex: "#5B2C83"), Color(hex: "#F5A9C8")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(width: 190, height: 4)
                    }
                    .srcLine()

                    // 16. Expect no result. The photo is next to the text, not behind it.
                    HStack(spacing: 12) {
                        Image(uiImage: photo)
                            .resizable()
                            .frame(width: 60, height: 30)
                            .accessibilityHidden(true)
                        Text("Flowers in the meadow")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 17. Expect no result. A solid badge on the photo.
                    Text("New this week")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 18. Expect no result. The photo is hidden, so the text is on the solid card.
                    Text("A walk along the pier")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().hidden())
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 19. Expect no result. WCAG 1.4.3 doesn't apply to a button that nobody can
                    // use.
                    Button {
                    } label: {
                        Text("Buy a ticket")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    }
                    .disabled(true)
                    .srcLine()

                    // MARK: Checks by a person: text with opacity, BB40011

                    // 20. Expect no result. The opacity is 1, so nothing shows through.
                    Text("Doors open at seven")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 21. Expect no result. The opacity of the background is 1.
                    Text("Two seats are left")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(6)
                        .background(Color(hex: "#1C1C1E").opacity(1))
                        .srcLine()

                    // 22. Expect no result. The text isn't shown at all, so there is nothing to
                    // read.
                    Text("Last updated today")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .padding(6)
                        .opacity(0)
                        .srcLine()

                    // 23. Expect no result. The layer is see-through, but the box around the text
                    // is solid.
                    Text("Shared with friends")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Color(hex: "#1C1C1E").opacity(0.3))
                        .srcLine()

                    // 24. Expect no result. Only the line is see-through. It isn't behind the text.
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Rain is expected")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .padding(6)
                            .background(Color(hex: "#FFFFFF"))
                        Color(hex: "#1C1C1E")
                            .opacity(0.3)
                            .frame(width: 150, height: 2)
                    }
                    .srcLine()

                    // 25. Expect no result. The color has an opacity value, but it is 1.
                    Text("Free for members")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(white: 0.24, opacity: 1))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 26. Expect no result. Only the icon is see-through.
                    HStack {
                        Image(systemName: "star")
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .opacity(0.4)
                            .accessibilityHidden(true)
                        Text("Limited edition")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 27. Expect no result. Only the shadow around the box is see-through.
                    Text("Bring your own lunch")
                        .font(.body)
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF").shadow(color: .black.opacity(0.3), radius: 3))
                        .srcLine()

                    // 28. Expect no result. WCAG 1.4.3 doesn't apply to a button that nobody can
                    // use.
                    Button {
                    } label: {
                        Text("Continue to payment")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color(hex: "#1C1C1E"))
                    }
                    .opacity(0.4)
                    .disabled(true)
                    .srcLine()

                    // MARK: Checks by a person: large text, which has its own checks

                    // 29. Expect no result. Large text on its own solid background.
                    Text("Mountains in the fog")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 30. Expect no result. 14pt bold is large text too.
                    Text("Editor picks")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 31. Expect no result. Large text without any opacity.
                    Text("Welcome aboard")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 32. Expect no result. The same at 14pt bold.
                    Text("Invited guests only")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // MARK: Checks by a person: the other components, BB40010 and BB40011

                    // 33. Expect no result. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Travel notes")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextEditor(text: .constant("Take the early boat"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .scrollContentBackground(.hidden)
                            .frame(width: 260, height: 44)
                            .accessibilityLabel("Travel notes")
                            .padding(0)
                            .background(Color(hex: "#FFFFFF"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 34. Expect no result. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Packing list")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextEditor(text: .constant("Warm coat and boots"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .scrollContentBackground(.hidden)
                            .frame(width: 260, height: 44)
                            .accessibilityLabel("Packing list")
                            .padding(0)
                            .background(Color(hex: "#1C1C1E").opacity(1))
                            .border(.primary)
                            .srcLine()
                    }

                    // 35. Expect no result. The text that a person typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Nickname")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Nickname", text: .constant("Sunny traveler"))
                            .textContentType(.nickname)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 36. Expect no result. The text that a person typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Middle name")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Middle name", text: .constant("Robin"))
                            .textContentType(.middleName)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .srcLine()
                    }

                    // 37. Expect no result. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Street address")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Street address", text: .constant(""), prompt: Text("Street and number").foregroundColor(Color(hex: "#1C1C1E")))
                            .textContentType(.streetAddressLine1)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 38. Expect no result. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Job title")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Job title", text: .constant(""), prompt: Text("Your job title").foregroundColor(Color(hex: "#3D3D3D").opacity(1)))
                            .textContentType(.jobTitle)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .srcLine()
                    }

                    // 39. Expect no result. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("New password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        SecureField("New password", text: .constant(""), prompt: Text("Choose a password").foregroundColor(Color(hex: "#1C1C1E")))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 40. Expect no result. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Confirm password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        SecureField("Confirm password", text: .constant(""), prompt: Text("Type it once more").foregroundColor(Color(hex: "#3D3D3D").opacity(1)))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(hex: "#FFFFFF"))
                            .border(.primary)
                            .srcLine()
                    }

                    // 41. Expect no result. The search text. `.searchable` has no setting for its
                    // color, so apps that change it build the field like this.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Search beaches")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(Color(hex: "#1C1C1E"))
                                .accessibilityHidden(true)
                            TextField("Search beaches", text: .constant("Sandy bay"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#1C1C1E"))
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .border(.primary)
                    }

                    // 42. Expect no result. The search text. `.searchable` has no setting for its
                    // color, so apps that change it build the field like this.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Search islands")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.white)
                                .accessibilityHidden(true)
                            TextField("Search islands", text: .constant("Palm island"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                                .srcLine()
                        }
                        .padding(8)
                        .background(Color(hex: "#1C1C1E").opacity(1))
                        .border(.primary)
                    }

                    // 43. Expect no result. A sentence with a link.
                    Text("See the [tide tables](https://example.com/tides) before you sail.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .tint(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 44. Expect no result. A sentence with a link.
                    Text("Check the [dress code](https://example.com/dress-code) before you go.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .tint(Color(hex: "#3D3D3D").opacity(1))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 45. Expect no result. A link on its own.
                    Link("View the route", destination: URL(string: "https://example.com/route")!)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 46. Expect no result. A link on its own.
                    Link("Report a problem", destination: URL(string: "https://example.com/problem")!)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 47. Expect no result. The last word has its own color.
                    Text("The next ferry leaves \(Text("soon").foregroundColor(Color(hex: "#3D3D3D")))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 48. Expect no result. The last word has its own color.
                    Text("Your table is \(Text("ready").foregroundColor(Color(hex: "#3D3D3D").opacity(1)))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#3D3D3D"))
                        .padding(6)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 49. Expect no result. A button.
                    Button {
                    } label: {
                        Text("Start the tour")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .padding(12)
                            .background(Color(hex: "#FFFFFF"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    }
                    .srcLine()

                    // 50. Expect no result. A button.
                    Button {
                    } label: {
                        Text("Skip this step")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color(hex: "#1C1C1E").opacity(1))
                    }
                    .srcLine()

                    // 51. Expect no result. The button's own style draws the photo and the box in
                    // front of it.
                    Button("Reserve a seat") {}
                        .buttonStyle(PhotoButtonStyle(photo: photo))
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .srcLine()

                    // 52. Expect no result. A button in a system style. The style draws the
                    // background.
                    Button("Send a postcard") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .tint(Color(hex: "#1C1C1E").opacity(1))
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // 53. Expect no result. A button that opens a menu.
                    Menu {
                        Button("Audio guide") {}
                        Button("Printed guide") {}
                    } label: {
                        Text("Choose a guide")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .padding(6)
                            .background(Color(hex: "#FFFFFF"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    }
                    .srcLine()

                    // 54. Expect no result. A button that opens a menu.
                    Menu {
                        Button("Saturday") {}
                        Button("Sunday") {}
                    } label: {
                        Text("Choose a day")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                            .padding(6)
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .srcLine()

                    // 55. Expect no result. The value of a picker in the menu style. `.segmented`
                    // has no setting for its text color.
                    Picker("Room", selection: .constant("Sea view")) {
                        Text("Sea view").tag("Sea view")
                        Text("City view").tag("City view")
                    }
                    .pickerStyle(.menu)
                    .tint(Color(hex: "#1C1C1E"))
                    .padding(2)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 56. Expect no result. The value of a picker in the menu style. `.segmented`
                    // has no setting for its text color.
                    Picker("Bed", selection: .constant("Twin beds")) {
                        Text("Twin beds").tag("Twin beds")
                        Text("One bed").tag("One bed")
                    }
                    .pickerStyle(.menu)
                    .tint(Color(hex: "#3D3D3D").opacity(1))
                    .padding(2)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 57. Expect no result. The rows of a picker wheel.
                    Picker("Cabin", selection: .constant("Upper deck")) {
                        Text("Upper deck")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                            .tag("Upper deck")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .padding(0)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 58. Expect no result. The rows of a picker wheel.
                    Picker("Seat", selection: .constant("Window side")) {
                        Text("Window side")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                            .tag("Window side")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .padding(0)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 59. Expect no result. The title of the selected tab. SwiftUI has no setting
                    // for the others.
                    TabView {
                        Text("Welcome home")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(.systemBackground))
                            .tabItem { Label("Home", systemImage: "house") }
                        Text("Your map")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(.systemBackground))
                            .tabItem { Label("Map", systemImage: "map") }
                    }
                    .tint(.primary)
                    .frame(height: 160)
                    .padding(0)
                    .background(Color(.systemBackground))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 60. Expect no result. The title of the selected tab. SwiftUI has no setting
                    // for the others.
                    TabView {
                        Text("Nothing new today")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(.systemBackground))
                            .tabItem { Label("News", systemImage: "newspaper") }
                        Text("No messages yet")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(.systemBackground))
                            .tabItem { Label("Chat", systemImage: "message") }
                    }
                    .tint(Color.primary.opacity(1))
                    .frame(height: 160)
                    .srcLine()

                    // 61. Expect no result. A text in the navigation bar. SwiftUI moves it to the
                    // bar at the top of the screen.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Text("Trip")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(Color(hex: "#1C1C1E"))
                                        .fixedSize()
                                        .padding(4)
                                        .background(Color(hex: "#FFFFFF"))
                                        .padding(12)
                                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                                        .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 62. Expect no result. A text in the navigation bar. SwiftUI moves it to the
                    // bar at the top of the screen.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Text("Help")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                                        .background(Color(hex: "#FFFFFF"))
                                        .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 63. Expect no result. A text button in the navigation bar. SwiftUI moves it
                    // to the bar at the top of the screen.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Button {
                                    } label: {
                                        Text("Save")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#1C1C1E"))
                                            .fixedSize()
                                            .padding(4)
                                            .background(Color(hex: "#FFFFFF"))
                                            .padding(12)
                                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                                    }
                                    .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 64. Expect no result. A text button in the navigation bar. SwiftUI moves it
                    // to the bar at the top of the screen.
                    NavigationStack {
                        Color(hex: "#FFFFFF")
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button {
                                    } label: {
                                        Text("Undo")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                                            .background(Color(hex: "#FFFFFF"))
                                    }
                                    .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 65. Expect no result. A row of a list.
                    // 66. Expect no result. The header above it.
                    List {
                        Section {
                            Text("Rome in autumn")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#1C1C1E"))
                                .listRowBackground(Color(hex: "#FFFFFF"))
                                .srcLine()
                        } header: {
                            Text("Past trips")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(hex: "#1C1C1E"))
                                .padding(4)
                                .background(Color(hex: "#FFFFFF"))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                                .srcLine()
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .scrollDisabled(true)
                    .frame(height: 150)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))

                    // 67. Expect no result. A row of a list.
                    // 68. Expect no result. The header above it.
                    List {
                        Section {
                            Text("Oslo in winter")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                                .listRowBackground(Color(hex: "#1C1C1E").opacity(1))
                                .srcLine()
                        } header: {
                            Text("Saved trips")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                                .background(Color(hex: "#FFFFFF"))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                                .srcLine()
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .background(Color(hex: "#FFFFFF"))

                    // 69. Expect no result. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Weather alerts")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 70. Expect no result. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Quiet mode")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 71. Expect no result. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of guests")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .accessibilityValue("2")
                    .srcLine()

                    // 72. Expect no result. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of bags")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color.primary.opacity(1))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .accessibilityValue("2")
                    .srcLine()

                    // 73. Expect no result. The label of a date picker. The date itself has no
                    // setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Arrival date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 74. Expect no result. The label of a date picker. The date itself has no
                    // setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Departure date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color.primary.opacity(1))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 75. Expect no result. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Loading the map")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 76. Expect no result. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Sending photos")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 77. Expect no result. Text with an icon beside it.
                    Label {
                        Text("Lookout point")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    } icon: {
                        Image(systemName: "eye")
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 78. Expect no result. Text with an icon beside it.
                    Label {
                        Text("Silent zone")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    } icon: {
                        Image(systemName: "moon")
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 79. Expect no result. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Menu for today")
                        } label: {
                            Text("See the full menu")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#1C1C1E"))
                                .padding(6)
                                .background(Color(hex: "#FFFFFF"))
                                .padding(12)
                                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        }
                        .srcLine()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(hex: "#FFFFFF"))
                    }
                    .frame(height: 100)

                    // 80. Expect no result. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Review details")
                        } label: {
                            Text("See all reviews")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                                .padding(6)
                                .background(Color(hex: "#FFFFFF"))
                        }
                        .srcLine()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(hex: "#FFFFFF"))
                    }
                    .frame(height: 100)

                    // 81. Expect no result. The label of an expanding section.
                    DisclosureGroup {
                        Text("Sunscreen and a hat")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("What to bring")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 82. Expect no result. The label of an expanding section.
                    DisclosureGroup {
                        Text("Take bus number 4")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("How to get there")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color.primary.opacity(1))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 83. Expect no result. The title of a group box.
                    GroupBox {
                        Text("4 sailors")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("Your crew")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .backgroundStyle(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 84. Expect no result. The title of a group box.
                    GroupBox {
                        Text("Deck 5")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("Your cabin")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    }
                    .backgroundStyle(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 85. Expect no result. The label of a color picker. iOS names every color
                    // picker "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $sailColor) {
                        Text("Sail color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 86. Expect no result. The label of a color picker. iOS names every color
                    // picker "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $flagColor) {
                        Text("Flag color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 87. Expect no result. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Fuel level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .gaugeStyle(.linearCapacity)
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 88. Expect no result. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Water level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    }
                    .gaugeStyle(.linearCapacity)
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 89. Expect no result. The value beside a label. The label has its own solid
                    // background.
                    LabeledContent {
                        Text("Opens at six")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    } label: {
                        Text("Boarding")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 90. Expect no result. The value beside a label. The label has its own solid
                    // background.
                    LabeledContent {
                        Text("One bag left")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    } label: {
                        Text("Luggage")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .padding(8)
                    .background(Color(hex: "#FFFFFF"))
                    .srcLine()

                    // 91. Expect no result. The message of an empty screen. Its title has its own
                    // solid background.
                    ContentUnavailableView {
                        Text("No tickets yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } description: {
                        Text("Your tickets appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#1C1C1E"))
                    }
                    .frame(height: 120)
                    .padding(0)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 92. Expect no result. The message of an empty screen. Its title has its own
                    // solid background.
                    ContentUnavailableView {
                        Text("No stamps yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } description: {
                        Text("Your stamps appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .frame(height: 120)
                    .padding(0)
                    .background(Color(hex: "#1C1C1E").opacity(1))
                    .srcLine()

                    LargeTextRows(photo: photo)
                }
                .padding()
            }
            .navigationTitle("Composited Contrast (Pass)")
        }
    }
}

/// Rows 93 to 164: large text, BB40014 and BB40016.
private struct LargeTextRows: View {
    let photo: UIImage
    @State private var wallColor = Color.blue
    @State private var doorColor = Color.red

    var body: some View {
        // MARK: Checks by a person: large text over an image, BB40014

        // 93. Expect no result. A black layer covers the whole photo.
        Text("A quiet village")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(12)
            .background(Color.black.opacity(1))
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 94. Expect no result. The photo ends above the text.
        VStack(alignment: .leading, spacing: 0) {
            Image(uiImage: photo)
                .accessibilityHidden(true)
            Text("The stone bridge")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .padding(6)
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 95. Expect no result. The photo is behind the card, but the box around the text is solid.
        ZStack {
            Image(uiImage: photo)
                .accessibilityHidden(true)
            VStack {
                Text("Evening in the park")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#1C1C1E"))
            }
            .padding(12)
            .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 96. Expect no result. The gradient is only a thin line below the text.
        VStack(alignment: .leading, spacing: 0) {
            Text("Lights of the city")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .padding(6)
                .background(Color(hex: "#FFFFFF"))
            LinearGradient(
                colors: [Color(hex: "#5B2C83"), Color(hex: "#F5A9C8")],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(width: 190, height: 4)
        }
        .srcLine()

        // 97. Expect no result. The photo is next to the text, not behind it.
        HStack(spacing: 12) {
            Image(uiImage: photo)
                .resizable()
                .frame(width: 60, height: 30)
                .accessibilityHidden(true)
            Text("Leaves on the path")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 98. Expect no result. A solid badge on the photo. Heavy is bolder than bold.
        Text("Staff favorites")
            .font(.system(size: 14, weight: .heavy))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 99. Expect no result. The photo is hidden, so the text is on the solid card.
        Text("Only this month")
            .font(.system(size: 14))
            .bold()
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().hidden())
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 100. Expect no result. A title on its own solid background.
        Text("Old castle")
            .font(.title)
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 101. Expect no result. A font from its name and size.
        Text("The clock tower")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 102. Expect no result. WCAG 1.4.3 doesn't apply to a button that nobody can use.
        Button {
        } label: {
            Text("Buy a poster")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        }
        .disabled(true)
        .srcLine()

        // MARK: Checks by a person: large text with opacity, BB40016

        // 103. Expect no result. The opacity of the background is 1.
        Text("Three rooms are free")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(6)
            .background(Color(hex: "#1C1C1E").opacity(1))
            .srcLine()

        // 104. Expect no result. The text isn't shown at all, so there is nothing to read.
        Text("Updated an hour ago")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D"))
            .padding(6)
            .opacity(0)
            .srcLine()

        // 105. Expect no result. The layer is see-through, but the box around the text is solid.
        Text("Shared with the team")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Color(hex: "#1C1C1E").opacity(0.3))
            .srcLine()

        // 106. Expect no result. Only the line is see-through. It isn't behind the text.
        VStack(alignment: .leading, spacing: 0) {
            Text("Snow is expected")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .padding(6)
                .background(Color(hex: "#FFFFFF"))
            Color(hex: "#1C1C1E")
                .opacity(0.3)
                .frame(width: 150, height: 2)
        }
        .srcLine()

        // 107. Expect no result. The color has an opacity value, but it is 1.
        Text("Free for students")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(white: 0.24, opacity: 1))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 108. Expect no result. Only the icon is see-through.
        HStack {
            Image(systemName: "star")
                .foregroundColor(Color(hex: "#1C1C1E"))
                .opacity(0.4)
                .accessibilityHidden(true)
            Text("Members only")
                .font(.system(size: 14, weight: .heavy))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 109. Expect no result. Only the shadow around the box is see-through.
        Text("Last chance")
            .font(.system(size: 14))
            .bold()
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF").shadow(color: .black.opacity(0.3), radius: 3))
            .srcLine()

        // 110. Expect no result. The opacity is 1, so nothing shows through.
        Text("Good morning")
            .font(.title)
            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 111. Expect no result. A font from its name and size.
        Text("A letter for you")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 112. Expect no result. WCAG 1.4.3 doesn't apply to a button that nobody can use.
        Button {
        } label: {
            Text("Continue to checkout")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Color(hex: "#1C1C1E"))
        }
        .opacity(0.4)
        .disabled(true)
        .srcLine()

        // MARK: Checks by a person: the other components, BB40014 and BB40016

        // 113. Expect no result. A text box with several lines.
        VStack(alignment: .leading, spacing: 4) {
            Text("Garden diary")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextEditor(text: .constant("Water the roses first"))
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .scrollContentBackground(.hidden)
                .frame(width: 260, height: 44)
                .accessibilityLabel("Garden diary")
                .padding(0)
                .background(Color(hex: "#FFFFFF"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 114. Expect no result. A text box with several lines.
        VStack(alignment: .leading, spacing: 4) {
            Text("Shopping list")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextEditor(text: .constant("Bread and green apples"))
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .scrollContentBackground(.hidden)
                .frame(width: 260, height: 44)
                .accessibilityLabel("Shopping list")
                .padding(0)
                .background(Color(hex: "#1C1C1E").opacity(1))
                .border(.primary)
                .srcLine()
        }

        // 115. Expect no result. The text that a person typed.
        VStack(alignment: .leading, spacing: 4) {
            Text("Display name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Display name", text: .constant("Quiet reader"))
                .textContentType(.nickname)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 116. Expect no result. The text that a person typed.
        VStack(alignment: .leading, spacing: 4) {
            Text("Family name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Family name", text: .constant("Garcia"))
                .textContentType(.familyName)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(.primary)
                .srcLine()
        }

        // 117. Expect no result. A placeholder is real text and is not exempt.
        VStack(alignment: .leading, spacing: 4) {
            Text("Town")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Town", text: .constant(""), prompt: Text("Town or village").foregroundColor(Color(hex: "#1C1C1E")))
                .textContentType(.addressCity)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 118. Expect no result. A placeholder is real text and is not exempt.
        VStack(alignment: .leading, spacing: 4) {
            Text("Company")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Company", text: .constant(""), prompt: Text("Your company name").foregroundColor(Color(hex: "#3D3D3D").opacity(1)))
                .textContentType(.organizationName)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(.primary)
                .srcLine()
        }

        // 119. Expect no result. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Password", text: .constant(""), prompt: Text("Enter your password").foregroundColor(Color(hex: "#1C1C1E")))
                .textContentType(.password)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 120. Expect no result. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Old password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Old password", text: .constant(""), prompt: Text("Your old password").foregroundColor(Color(hex: "#3D3D3D").opacity(1)))
                .textContentType(.password)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(hex: "#FFFFFF"))
                .border(.primary)
                .srcLine()
        }

        // 121. Expect no result. The search text. `.searchable` has no setting for its color, so
        // apps that change it build the field like this.
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(Color(hex: "#1C1C1E"))
                .accessibilityHidden(true)
            TextField("Search books", text: .constant("Winter tales"))
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .srcLine()
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .border(.primary)

        // 122. Expect no result. The search text. `.searchable` has no setting for its color, so
        // apps that change it build the field like this.
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white)
                .accessibilityHidden(true)
            TextField("Search songs", text: .constant("Blue river"))
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .srcLine()
        }
        .padding(8)
        .background(Color(hex: "#1C1C1E").opacity(1))
        .border(.primary)

        // 123. Expect no result. A sentence with a link.
        Text("Read the [floor plan](https://example.com/floor-plan) before you visit.")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .tint(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 124. Expect no result. A sentence with a link.
        Text("Check the [bus times](https://example.com/bus-times) before you leave.")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D"))
            .tint(Color(hex: "#3D3D3D").opacity(1))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 125. Expect no result. A link on its own.
        Link("View the gallery", destination: URL(string: "https://example.com/gallery")!)
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 126. Expect no result. A link on its own.
        Link("Report a mistake", destination: URL(string: "https://example.com/mistake")!)
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 127. Expect no result. The last word has its own color.
        Text("The next show starts \(Text("early").foregroundColor(Color(hex: "#3D3D3D")))")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 128. Expect no result. The last word has its own color.
        Text("Your order is \(Text("complete").foregroundColor(Color(hex: "#3D3D3D").opacity(1)))")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#3D3D3D"))
            .padding(6)
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 129. Expect no result. A button.
        Button {
        } label: {
            Text("Start the quiz")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .padding(12)
                .background(Color(hex: "#FFFFFF"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        }
        .srcLine()

        // 130. Expect no result. A button.
        Button {
        } label: {
            Text("Ask me later")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Color(hex: "#1C1C1E").opacity(1))
        }
        .srcLine()

        // 131. Expect no result. The button's own style draws the photo and the box in front of it.
        Button("Book a table") {}
            .buttonStyle(PhotoButtonStyle(photo: photo))
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .srcLine()

        // 132. Expect no result. A button in a system style. The style draws the background.
        Button("Send a gift card") {}
            .buttonStyle(.borderedProminent)
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .tint(Color(hex: "#1C1C1E").opacity(1))
            .background(Color(hex: "#FFFFFF"))
            .srcLine()

        // 133. Expect no result. A button that opens a menu.
        Menu {
            Button("English") {}
            Button("Spanish") {}
        } label: {
            Text("Choose a language")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .padding(6)
                .background(Color(hex: "#FFFFFF"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        }
        .srcLine()

        // 134. Expect no result. A button that opens a menu.
        Menu {
            Button("Small") {}
            Button("Medium") {}
        } label: {
            Text("Choose a size")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                .padding(6)
                .background(Color(hex: "#FFFFFF"))
        }
        .srcLine()

        // 135. Expect no result. The rows of a picker wheel.
        Picker("Hall", selection: .constant("Concert hall")) {
            Text("Concert hall")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
                .tag("Concert hall")
        }
        .pickerStyle(.wheel)
        .frame(height: 120)
        .padding(0)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 136. Expect no result. The rows of a picker wheel.
        Picker("Entrance", selection: .constant("North gate")) {
            Text("North gate")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                .tag("North gate")
        }
        .pickerStyle(.wheel)
        .frame(height: 120)
        .padding(0)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 137. Expect no result. A row of a list.
        // 138. Expect no result. The header above it.
        List {
            Section {
                Text("Paris in spring")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#1C1C1E"))
                    .listRowBackground(Color(hex: "#FFFFFF"))
                    .srcLine()
            } header: {
                Text("City breaks")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#1C1C1E"))
                    .padding(4)
                    .background(Color(hex: "#FFFFFF"))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
                    .srcLine()
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .frame(height: 150)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))

        // 139. Expect no result. A row of a list.
        // 140. Expect no result. The header above it.
        List {
            Section {
                Text("Kyoto in summer")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .listRowBackground(Color(hex: "#1C1C1E").opacity(1))
                    .srcLine()
            } header: {
                Text("Train trips")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    .background(Color(hex: "#FFFFFF"))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
                    .srcLine()
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .frame(height: 120)
        .background(Color(hex: "#FFFFFF"))

        // 141. Expect no result. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Concert alerts")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 142. Expect no result. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Night mode")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 143. Expect no result. The label of a stepper.
        Stepper(value: .constant(2), in: 1...9) {
            Text("Number of tickets")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.primary)
        }
        .padding(8)
        .background(Color(.systemBackground))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .accessibilityValue("2")
        .srcLine()

        // 144. Expect no result. The label of a stepper.
        Stepper(value: .constant(2), in: 1...9) {
            Text("Number of copies")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color.primary.opacity(1))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .accessibilityValue("2")
        .srcLine()

        // 145. Expect no result. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Opening date")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.primary)
        }
        .padding(8)
        .background(Color(.systemBackground))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 146. Expect no result. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Closing date")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color.primary.opacity(1))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 147. Expect no result. The label of a progress bar.
        ProgressView(value: 0.4) {
            Text("Loading the song")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 148. Expect no result. The label of a progress bar.
        ProgressView(value: 0.4) {
            Text("Saving the file")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 149. Expect no result. Text with an icon beside it.
        Label {
            Text("Picnic area")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        } icon: {
            Image(systemName: "leaf")
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 150. Expect no result. Text with an icon beside it.
        Label {
            Text("Reading room")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        } icon: {
            Image(systemName: "book")
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 151. Expect no result. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Program for today")
            } label: {
                Text("See the full program")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#1C1C1E"))
                    .padding(6)
                    .background(Color(hex: "#FFFFFF"))
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            }
            .srcLine()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(hex: "#FFFFFF"))
        }
        .frame(height: 100)

        // 152. Expect no result. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Award details")
            } label: {
                Text("See all awards")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
                    .padding(6)
                    .background(Color(hex: "#FFFFFF"))
            }
            .srcLine()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(hex: "#FFFFFF"))
        }
        .frame(height: 100)

        // 153. Expect no result. The label of an expanding section.
        DisclosureGroup {
            Text("Comfortable shoes")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } label: {
            Text("What to wear")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.primary)
        }
        .padding(8)
        .background(Color(.systemBackground))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 154. Expect no result. The label of an expanding section.
        DisclosureGroup {
            Text("Behind the station")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } label: {
            Text("Where to park")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color.primary.opacity(1))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 155. Expect no result. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your team")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .backgroundStyle(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 156. Expect no result. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your studio")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        }
        .backgroundStyle(Color(hex: "#FFFFFF"))
        .srcLine()

        // 157. Expect no result. The label of a color picker. iOS names every color picker "Color".
        // Combined with its label, this one has its own name.
        ColorPicker(selection: $wallColor) {
            Text("Wall color")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 158. Expect no result. The label of a color picker. iOS names every color picker "Color".
        // Combined with its label, this one has its own name.
        ColorPicker(selection: $doorColor) {
            Text("Door color")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 159. Expect no result. The label of a gauge.
        Gauge(value: 0.4) {
            Text("Battery level")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .gaugeStyle(.linearCapacity)
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 160. Expect no result. The label of a gauge.
        Gauge(value: 0.4) {
            Text("Sound level")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        }
        .gaugeStyle(.linearCapacity)
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 161. Expect no result. The value beside a label. The label has its own solid background.
        LabeledContent {
            Text("Closes at nine")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        } label: {
            Text("Museum")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 162. Expect no result. The value beside a label. The label has its own solid background.
        LabeledContent {
            Text("Two seats free")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D").opacity(1))
        } label: {
            Text("Theater")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        }
        .padding(8)
        .background(Color(hex: "#FFFFFF"))
        .srcLine()

        // 163. Expect no result. The message of an empty screen. Its title has its own solid
        // background.
        ContentUnavailableView {
            Text("No photos yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } description: {
            Text("Your photos appear here")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#1C1C1E"))
        }
        .frame(height: 120)
        .padding(0)
        .background(Color(hex: "#FFFFFF"))
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 164. Expect no result. The message of an empty screen. Its title has its own solid
        // background.
        ContentUnavailableView {
            Text("No songs yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } description: {
            Text("Your songs appear here")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .frame(height: 120)
        .padding(0)
        .background(Color(hex: "#1C1C1E").opacity(1))
        .srcLine()
    }
}

/// Draws a photo behind the title of a button, with a solid box in between.
private struct PhotoButtonStyle: ButtonStyle {
    let photo: UIImage

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(8)
            .background(Color(hex: "#FFFFFF"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
    }
}


// MARK: - Shared composited card shapes
// Used by the Partial and Fail tiers too, with different values passed in, so the only
// difference between the tiers is the numbers rather than the shape.

/// A card whose background carries an opacity, so the effective background is a composite
/// rather than the colour written at the call site.
func contrastCard(
    _ text: String,
    size: CGFloat,
    foreground: String,
    background: String,
    backgroundOpacity: Double
) -> some View {
    Text(text)
        .font(.system(size: size, weight: .heavy))
        .foregroundColor(Color(hex: foreground))
        .padding(10)
        .frame(maxWidth: 300, alignment: .leading)
        .background(Color(hex: background).opacity(backgroundOpacity))
}

/// A card taking an already-built `Color`, for the rows whose foreground is decided at runtime
/// by the appearance or by the Increase Contrast setting rather than by a hex literal.
func contrastCard(
    _ text: String,
    size: CGFloat,
    foregroundColor: Color,
    background: String
) -> some View {
    Text(text)
        .font(.system(size: size, weight: .heavy))
        .foregroundColor(foregroundColor)
        .padding(10)
        .frame(maxWidth: 300, alignment: .leading)
        .background(Color(hex: background))
}

/// Text over a system material. The material is the whole point: it has no colour of its own
/// that any property read could return, and it resolves differently over a light page than a
/// dark one, so only the rendered pixels answer the question.
func materialCard(_ text: String, foreground: Color) -> some View {
    Text(text)
        .font(.system(size: 15, weight: .heavy))
        .foregroundColor(foreground)
        .padding(10)
        .frame(maxWidth: 300, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8))
}

/// Text over a two-stop linear gradient. The contrast question here is what happens at each
/// END of the gradient, not at its midpoint.
struct GradientTextCard: View {
    let text: String
    let from: String
    let to: String
    let textColor: String

    var body: some View {
        Text(text)
            .font(.system(size: 15, weight: .heavy))
            .foregroundColor(Color(hex: textColor))
            .padding(14)
            .frame(maxWidth: 300, alignment: .leading)
            .background(
                LinearGradient(colors: [Color(hex: from), Color(hex: to)],
                               startPoint: .leading, endPoint: .trailing)
            )
    }
}

/// Text over a generated image with an optional black scrim between them. The image is drawn
/// from a fixed colour rather than loaded from an asset, so the effective background is known
/// and the fixture produces the same ratio on every machine.
struct ScrimmedImageTextCard: View {
    let text: String
    let imageColor: String
    let scrimOpacity: Double
    let textColor: String

    private var generatedImage: Image {
        let size = CGSize(width: 4, height: 4)
        let ui = UIGraphicsImageRenderer(size: size).image { context in
            UIColor(Color(hex: imageColor)).setFill()
            context.fill(CGRect(origin: .zero, size: size))
        }
        return Image(uiImage: ui)
    }

    var body: some View {
        Text(text)
            .font(.system(size: 15, weight: .heavy))
            .foregroundColor(Color(hex: textColor))
            .padding(16)
            .frame(maxWidth: 300, alignment: .leading)
            .background(
                generatedImage
                    .resizable()
                    .overlay(Color.black.opacity(scrimOpacity))
            )
    }
}

#Preview {
    AccessibleTextContrastCompositedPass()
}
