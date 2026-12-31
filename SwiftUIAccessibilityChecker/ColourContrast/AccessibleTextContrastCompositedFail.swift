import SwiftUI

/// TEXT CONTRAST — Fail tier, composited and adaptive (WCAG 1.4.3 AA).
///
/// Every scenario in rows 1 to 10 is below 3:1 once composited, so none of them is rescued by a large font or
/// a different threshold. The reason this tier still matters after the solid-background Fail
/// screen is that several of these read as HIGH-contrast pairings in the source: row 1 assigns
/// pure black, row 2 puts white on near-black. A checker that reads assigned colours and never
/// composites reports 21:1 and 17:1 for the two least readable rows on the screen.
///
/// The SwiftUI rule does composite, because it samples the rendered pixels rather than reading
/// properties — so this screen is where the SwiftUI path is STRONGER than its UIKit twin,
/// which reads `textColor` and cannot see view opacity or a material at all. What neither can
/// see is a configuration it is not running in, and rows 8 and 9 are built so that the failure
/// is present in the appearance and contrast setting the scan actually uses. The versions that
/// fail only in the OTHER configuration live on the Partial screen, because "passes in the one
/// configuration you tested" is that tier's whole character.
///
/// Scenarios covered (10):
///   1.  Text opacity 0.35     — effective #A6A6A6 on #FFFFFF → 2.43:1
///   2.  Background opacity 0.4 — #FFFFFF on effective #A4A4A5 → 2.49:1
///   3.  Three stacked layers   — three light layers, text near-invisible
///   4.  Blur material          — #9E9EA3 on a light material → ≈2.4:1
///   5.  Secondary on material  — pale grey sunk further into the material
///   6.  Gradient               — 2.88:1 at one end, 1.90:1 at the other
///   7.  Image, no scrim        — #FFFFFF on #C8D2DC → 1.53:1
///   8.  Dark panel, dark text  — #5A5A5E on #1C1C1E → 2.48:1 in EVERY appearance
///   9.  Increase Contrast      — #B4B4B4 → #C8C8C8: worse with the setting ON
///   10. Dynamic Type           — #7EB8F0 on #FFFFFF → 2.10:1 at every content size
///
/// Scenario 9 is the sharpest failure on the screen: the setting is read correctly and the
/// colour is then moved the WRONG WAY, so enabling the accessibility feature makes the text
/// worse for the user who enabled it. It fails at 2.07:1 with the setting off as well, so the
/// row is a finding in either state rather than only in the one a tester might not try.
///
/// CHECKS BY A PERSON: BB40010 and BB40011, rows 11 to 92.
///
/// BB40010 (standard text over an image) and BB40011 (standard text with opacity) ask a person to
/// check the contrast. The color behind the letters isn't the same everywhere, or it changes with
/// the page, so one measurement isn't enough.
///
/// Each of these rows fails on the screen in light mode. The photo is a light gray sky, so white
/// text on it is 1.5:1 or less, and 2.4:1 with the light tint. See-through text is 1.4:1, and white
/// text on a see-through background is 2.5:1. The rows with opacity pass in dark mode, because the
/// page behind them is black there. Standard text needs 4.5:1.
///
/// Rows 29 to 32 show large text (18pt, or 14pt bold). It has its own checks: BB40014 over an image
/// and BB40016 with opacity. BB40010 and BB40011 must not report it.
///
/// A gradient counts as an image, because the color behind the letters changes in the same way.
///
/// A product may also report a failure that it measures (BB40018 or BB40020).
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40510 and
/// BB40511, and the ones for large text BB40514 and BB40516.
///
/// Rows 33 to 92 repeat both cases for each component that shows text.
///
/// Not here, because SwiftUI has no setting for the color: the text of `.searchable`, of a
/// segmented picker, of the tabs that aren't selected, of a date, and of an alert.
///
/// Rows for BB40010 and BB40011 (82):
///   11. Text over a photo 17pt                      expect BB40010
///   12. Photo with a light tint 17pt                expect BB40010
///   13. Text in an overlay of a photo 17pt          expect BB40010
///   14. Photo behind a whole card 17pt              expect BB40010
///   15. Gradient 17pt                               expect BB40010
///   16. Photo pattern 17pt                          expect BB40010
///   17. Text over a photo 13pt bold                 expect BB40010
///   18. Body style over a photo 17pt                expect BB40010
///   19. Photo chosen by the app 17pt                expect BB40010
///   20. See-through text 17pt                       expect BB40011
///   21. See-through background 17pt                 expect BB40011
///   22. Faded text 17pt                             expect BB40011
///   23. Faded group 17pt                            expect BB40011
///   24. Two see-through layers 17pt                 expect BB40011
///   25. Color with its own opacity 17pt             expect BB40011
///   26. See-through text 13pt bold                  expect BB40011
///   27. See-through body style 17pt                 expect BB40011
///   28. Opacity chosen by the app 17pt              expect BB40011
///   29. Text over a photo 18pt                      expect BB40014
///   30. Text over a photo 14pt bold                 expect BB40014
///   31. See-through text 18pt                       expect BB40016
///   32. See-through text 14pt bold                  expect BB40016
///   33. Text box 17pt over a photo                  expect BB40010
///   34. Text box 17pt, see-through background       expect BB40011
///   35. Text field 17pt over a photo                expect BB40010
///   36. Text field 17pt, see-through text           expect BB40011
///   37. Placeholder 17pt over a photo               expect BB40010
///   38. Placeholder 17pt, see-through text          expect BB40011
///   39. Password hint 17pt over a photo             expect BB40010
///   40. Password hint 17pt, see-through text        expect BB40011
///   41. Search text 17pt over a photo               expect BB40010
///   42. Search text 17pt, see-through background    expect BB40011
///   43. Link in text 17pt over a photo              expect BB40010
///   44. Link in text 17pt, see-through text         expect BB40011
///   45. Link 17pt over a photo                      expect BB40010
///   46. Link 17pt, see-through text                 expect BB40011
///   47. Colored word 17pt over a photo              expect BB40010
///   48. Colored word 17pt, see-through text         expect BB40011
///   49. Button 17pt over a photo                    expect BB40010
///   50. Button 17pt, see-through background         expect BB40011
///   51. Filled button 17pt over a photo             expect BB40010
///   52. Filled button 17pt, see-through background  expect BB40011
///   53. Menu button 17pt over a photo               expect BB40010
///   54. Menu button 17pt, see-through text          expect BB40011
///   55. Picker menu 17pt over a photo               expect BB40010
///   56. Picker menu 17pt, see-through text          expect BB40011
///   57. Picker wheel 17pt over a photo              expect BB40010
///   58. Picker wheel 17pt, see-through text         expect BB40011
///   59. Tab bar item over a photo                   expect BB40010
///   60. Tab bar item, see-through text              expect BB40011
///   61. Bar text 17pt over a photo                  expect BB40010
///   62. Bar text 17pt, see-through text             expect BB40011
///   63. Toolbar button 17pt over a photo            expect BB40010
///   64. Toolbar button 17pt, see-through text       expect BB40011
///   65. List row 17pt over a photo                  expect BB40010
///   66. List header 15pt over a photo               expect BB40010
///   67. List row 17pt, see-through background       expect BB40011
///   68. List header 15pt, see-through text          expect BB40011
///   69. Toggle label 17pt over a photo              expect BB40010
///   70. Toggle label 17pt, see-through text         expect BB40011
///   71. Stepper label 17pt over a photo             expect BB40010
///   72. Stepper label 17pt, see-through text        expect BB40011
///   73. Date label 17pt over a photo                expect BB40010
///   74. Date label 17pt, see-through text           expect BB40011
///   75. Progress label 15pt over a photo            expect BB40010
///   76. Progress label 15pt, see-through text       expect BB40011
///   77. Icon label 17pt over a photo                expect BB40010
///   78. Icon label 17pt, see-through text           expect BB40011
///   79. Navigation link 17pt over a photo           expect BB40010
///   80. Navigation link 17pt, see-through text      expect BB40011
///   81. Expanding section 17pt over a photo         expect BB40010
///   82. Expanding section 17pt, see-through text    expect BB40011
///   83. Group box title 17pt over a photo           expect BB40010
///   84. Group box title 17pt, see-through text      expect BB40011
///   85. Color picker label 17pt over a photo        expect BB40010
///   86. Color picker label 17pt, see-through text   expect BB40011
///   87. Gauge label 17pt over a photo               expect BB40010
///   88. Gauge label 17pt, see-through text          expect BB40011
///   89. Labeled value 17pt over a photo             expect BB40010
///   90. Labeled value 17pt, see-through text        expect BB40011
///   91. Empty state 17pt over a photo               expect BB40010
///   92. Empty state 17pt, see-through background    expect BB40011
///
/// CHECKS BY A PERSON, LARGE TEXT: BB40014 and BB40016, rows 29 to 32 and 93 to 164.
///
/// Large text is at least 18pt, or at least 14pt and bold. It needs 3:1 instead of 4.5:1. BB40014
/// (large text over an image) and BB40016 (large text with opacity) ask a person to check it, for
/// the same reasons as BB40010 and BB40011, which must not report these rows.
///
/// The colors are the same as in rows 11 to 92. Each of these rows fails in light mode with the
/// lower limit too, because its text is below 3:1.
///
/// Rows 93 to 112 show other ways to write large text. Rows 113 to 164 repeat both cases for each
/// component that shows text. The tab bar, the picker menu, and the navigation bar aren't there:
/// SwiftUI has no setting for the text size of a tab, iOS always shows the value of a picker menu
/// at 17pt, and SwiftUI moves the buttons of every bar to the one at the top of this screen, where
/// rows 61 to 64 fill the space.
///
/// Rows for BB40014 and BB40016 (72, and rows 29 to 32 above):
///   93. Photo with a light tint 18pt                expect BB40014
///   94. Text in an overlay of a photo 18pt          expect BB40014
///   95. Photo behind a whole card 18pt              expect BB40014
///   96. Gradient 18pt                               expect BB40014
///   97. Photo pattern 18pt                          expect BB40014
///   98. Text over a photo 14pt heavy                expect BB40014
///   99. Text over a photo, bold modifier 14pt       expect BB40014
///   100. Title style over a photo 28pt               expect BB40014
///   101. Custom font over a photo 18pt               expect BB40014
///   102. Photo chosen by the app 18pt                expect BB40014
///   103. See-through background 18pt                 expect BB40016
///   104. Faded text 18pt                             expect BB40016
///   105. Faded group 18pt                            expect BB40016
///   106. Two see-through layers 18pt                 expect BB40016
///   107. Color with its own opacity 18pt             expect BB40016
///   108. See-through text 14pt heavy                 expect BB40016
///   109. See-through text, bold modifier 14pt        expect BB40016
///   110. See-through title style 28pt                expect BB40016
///   111. See-through custom font 18pt                expect BB40016
///   112. Opacity chosen by the app 18pt              expect BB40016
///   113. Text box 18pt over a photo                  expect BB40014
///   114. Text box 18pt, see-through background       expect BB40016
///   115. Text field 18pt over a photo                expect BB40014
///   116. Text field 18pt, see-through text           expect BB40016
///   117. Placeholder 18pt over a photo               expect BB40014
///   118. Placeholder 18pt, see-through text          expect BB40016
///   119. Password hint 18pt over a photo             expect BB40014
///   120. Password hint 18pt, see-through text        expect BB40016
///   121. Search text 18pt over a photo               expect BB40014
///   122. Search text 18pt, see-through background    expect BB40016
///   123. Link in text 18pt over a photo              expect BB40014
///   124. Link in text 18pt, see-through text         expect BB40016
///   125. Link 18pt over a photo                      expect BB40014
///   126. Link 18pt, see-through text                 expect BB40016
///   127. Colored word 18pt over a photo              expect BB40014
///   128. Colored word 18pt, see-through text         expect BB40016
///   129. Button 18pt over a photo                    expect BB40014
///   130. Button 18pt, see-through background         expect BB40016
///   131. Filled button 18pt over a photo             expect BB40014
///   132. Filled button 18pt, see-through background  expect BB40016
///   133. Menu button 18pt over a photo               expect BB40014
///   134. Menu button 18pt, see-through text          expect BB40016
///   135. Picker wheel 18pt over a photo              expect BB40014
///   136. Picker wheel 18pt, see-through text         expect BB40016
///   137. List row 18pt over a photo                  expect BB40014
///   138. List header 18pt over a photo               expect BB40014
///   139. List row 18pt, see-through background       expect BB40016
///   140. List header 18pt, see-through text          expect BB40016
///   141. Toggle label 18pt over a photo              expect BB40014
///   142. Toggle label 18pt, see-through text         expect BB40016
///   143. Stepper label 18pt over a photo             expect BB40014
///   144. Stepper label 18pt, see-through text        expect BB40016
///   145. Date label 18pt over a photo                expect BB40014
///   146. Date label 18pt, see-through text           expect BB40016
///   147. Progress label 18pt over a photo            expect BB40014
///   148. Progress label 18pt, see-through text       expect BB40016
///   149. Icon label 18pt over a photo                expect BB40014
///   150. Icon label 18pt, see-through text           expect BB40016
///   151. Navigation link 18pt over a photo           expect BB40014
///   152. Navigation link 18pt, see-through text      expect BB40016
///   153. Expanding section 18pt over a photo         expect BB40014
///   154. Expanding section 18pt, see-through text    expect BB40016
///   155. Group box title 18pt over a photo           expect BB40014
///   156. Group box title 18pt, see-through text      expect BB40016
///   157. Color picker label 18pt over a photo        expect BB40014
///   158. Color picker label 18pt, see-through text   expect BB40016
///   159. Gauge label 18pt over a photo               expect BB40014
///   160. Gauge label 18pt, see-through text          expect BB40016
///   161. Labeled value 18pt over a photo             expect BB40014
///   162. Labeled value 18pt, see-through text        expect BB40016
///   163. Empty state 18pt over a photo               expect BB40014
///   164. Empty state 18pt, see-through background    expect BB40016
///
/// Deliberately broken; reference only.
struct AccessibleTextContrastCompositedFail: View {

    /// A gray sky with lighter clouds.
    private let photo = UIGraphicsImageRenderer(size: CGSize(width: 190, height: 45)).image { context in
        UIColor(white: 0.82, alpha: 1).setFill()
        context.fill(CGRect(x: 0, y: 0, width: 190, height: 45))
        UIColor(white: 0.92, alpha: 1).setFill()
        for x in stride(from: 10, to: 190, by: 60) {
            context.cgContext.fillEllipse(in: CGRect(x: x, y: 8, width: 36, height: 16))
        }
    }
    /// The app learns this while it runs.
    @State private var daysLate = 2
    @State private var sailColor = Color.blue
    @State private var flagColor = Color.red

    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // 1. Pure black at 0.35 opacity composites to #A6A6A6 — 2.43:1. The source
                    // says #000000, which is the maximum contrast possible.
                    contrastCard("Text drawn at 35% opacity", size: 17, foreground: "#000000")
                        .opacity(0.35)
                        .srcLine()

                    // 2. A near-black panel at 0.4 composites to #A4A4A5, so white text sits at
                    // 2.49:1. The source pairing computes to 17:1 if the opacity is ignored.
                    contrastCard("White text on a translucent panel", size: 15,
                                 foreground: "#FFFFFF", background: "#1C1C1E", backgroundOpacity: 0.4)
                        .srcLine()

                    // 3. Three stacked light layers over white. Each is nearly transparent, the
                    // composite is barely darker than the page, and white text on it is
                    // effectively invisible.
                    contrastCard("Text over three translucent layers", size: 15,
                                 foreground: "#FFFFFF", background: "#1C1C1E", backgroundOpacity: 0.1)
                        .padding(4)
                        .background(Color(hex: "#FFFFFF").opacity(0.5))
                        .padding(4)
                        .background(Color(hex: "#1C1C1E").opacity(0.15))
                        .srcLine()

                    // 4. Light grey on a light material.
                    materialCard("Text over a blur material", foreground: Color(hex: "#9E9EA3"))
                        .srcLine()

                    // 5. `.secondary` sinks text into its material by design, and starting from
                    // a pale grey sinks it below any usable ratio. The resulting colour is not
                    // knowable from the source at all — it is computed by the renderer from the
                    // material and the backdrop, which is itself the finding: it cannot be
                    // verified statically, only sampled.
                    Text("Secondary style over a material")
                        .font(.system(size: 15, weight: .heavy))
                        .foregroundStyle(.secondary)
                        .foregroundColor(Color(hex: "#C4C4C8"))
                        .padding(10)
                        .frame(maxWidth: 300, alignment: .leading)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8))
                        .srcLine()

                    // 6. A pale gradient — white text runs from 2.88:1 down to 1.90:1, so no
                    // point along the string reaches even the large-text floor.
                    GradientTextCard(text: "Unreadable across the whole gradient",
                                     from: "#3AA0E0", to: "#7FC4F0", textColor: "#FFFFFF")
                        .srcLine()

                    // 7. No scrim at all: white caption directly on a light image — 1.53:1.
                    // This is the single most common contrast failure in shipping apps, because
                    // it is created by swapping a dark hero image for a light one long after
                    // the caption was designed.
                    ScrimmedImageTextCard(text: "Caption over a photo",
                                          imageColor: "#C8D2DC", scrimOpacity: 0.0,
                                          textColor: "#FFFFFF")
                        .srcLine()

                    // 8. One hardcoded dark grey on a near-black panel. 2.48:1, and the value
                    // is fixed, so it fails in light mode and in dark mode alike — no
                    // configuration rescues it.
                    contrastCard("Dark text on a dark panel", size: 15,
                                 foreground: "#5A5A5E", background: "#1C1C1E")
                        .srcLine()

                    // 9. Increase Contrast handled backwards — see the note in the type
                    // comment. 2.07:1 with the setting off, 1.72:1 with it on.
                    contrastCard("Lightens when Increase Contrast is on", size: 15,
                                 foregroundColor: contrast == .increased
                                     ? Color(hex: "#C8C8C8")   // 1.72:1 — worse with it ON
                                     : Color(hex: "#B4B4B4"),  // 2.07:1
                                 background: "#FFFFFF")
                        .srcLine()

                    // 10. Fails at every content size, so there is no configuration in which
                    // this one passes.
                    Text("Fails at every Dynamic Type size")
                        .font(.body)
                        .fontWeight(.heavy)
                        .foregroundColor(Color(hex: "#7EB8F0"))
                        .padding(10)
                        .frame(maxWidth: 300, alignment: .leading)
                        .background(Color(hex: "#FFFFFF"))
                        .srcLine()

                    // MARK: Checks by a person: text over an image, BB40010

                    // 11. Expect BB40010. The photo is right behind the text.
                    Text("Boats in the harbor")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 12. Expect BB40010. A layer over the photo makes it darker, but not enough.
                    Text("An island at noon")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Color.black.opacity(0.2))
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 13. Expect BB40010. The text is an overlay of the photo itself.
                    Image(uiImage: photo)
                        .accessibilityHidden(true)
                        .overlay {
                            Text("The old lighthouse")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                        }
                        .srcLine()

                    // 14. Expect BB40010. The photo belongs to the card, not to the text.
                    ZStack {
                        Image(uiImage: photo)
                            .accessibilityHidden(true)
                        VStack {
                            Text("Morning at the market")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                        }
                        .padding(12)
                    }
                    .srcLine()

                    // 15. Expect BB40010. A gradient is like a photo: the color behind the letters
                    // changes.
                    Text("Colors of the sunset")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(
                            LinearGradient(
                                colors: [Color(hex: "#FF9F0A"), Color(hex: "#FFD60A")],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .srcLine()

                    // 16. Expect BB40010. The photo fills the background as a pattern.
                    Text("Flowers in the meadow")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(ImagePaint(image: Image(uiImage: photo)))
                        .srcLine()

                    // 17. Expect BB40010. 13pt bold is still standard text.
                    Text("New this week")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 18. Expect BB40010. The body style is standard text at the default text size.
                    Text("A walk along the pier")
                        .font(.body)
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 19. Expect BB40010. The app decides while it runs whether to show the photo.
                    Text("The ferry is delayed")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background {
                            if daysLate > 0 {
                                Image(uiImage: photo).resizable().accessibilityHidden(true)
                            }
                        }
                        .srcLine()

                    // MARK: Checks by a person: text with opacity, BB40011

                    // 20. Expect BB40011. The page shows through the text, and it changes in dark
                    // mode.
                    Text("Doors open at seven")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 21. Expect BB40011. The page shows through the background of the text.
                    Text("Two seats are left")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(6)
                        .background(Color(hex: "#1C1C1E").opacity(0.4))
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 22. Expect BB40011. The opacity belongs to the text view, not to its color.
                    Text("Last updated today")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#C7C7CC"))
                        .padding(6)
                        .opacity(0.7)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 23. Expect BB40011. The opacity belongs to the stack around the text.
                    VStack {
                        Text("Shared with friends")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC"))
                    }
                    .padding(6)
                    .opacity(0.7)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 24. Expect BB40011. The page shows through both layers.
                    Text("Rain is expected")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(6)
                        .background(Color(hex: "#1C1C1E").opacity(0.2))
                        .padding(6)
                        .background(Color(hex: "#1C1C1E").opacity(0.25))
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 25. Expect BB40011. The opacity is a part of the color.
                    Text("Free for members")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(white: 0.78, opacity: 0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 26. Expect BB40011. 13pt bold is still standard text.
                    Text("Limited edition")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 27. Expect BB40011. The body style is standard text at the default text size.
                    Text("Bring your own lunch")
                        .font(.body)
                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 28. Expect BB40011. The app decides while it runs how see-through the text
                    // is.
                    Text("Your pass has expired")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#C7C7CC"))
                        .padding(6)
                        .opacity(daysLate > 0 ? 0.7 : 1)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // MARK: Checks by a person: large text, which has its own checks

                    // 29. Expect BB40014. BB40014 covers large text over an image.
                    Text("Mountains in the fog")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 30. Expect BB40014. 14pt bold is large text too.
                    Text("Editor picks")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 31. Expect BB40016. BB40016 covers large text with opacity.
                    Text("Welcome aboard")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 32. Expect BB40016. 14pt bold is large text too.
                    Text("Invited guests only")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // MARK: Checks by a person: the other components, BB40010 and BB40011

                    // 33. Expect BB40010. A text box with several lines.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Travel notes")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextEditor(text: .constant("Take the early boat"))
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .scrollContentBackground(.hidden)
                            .frame(width: 260, height: 44)
                            .accessibilityLabel("Travel notes")
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 34. Expect BB40011. A text box with several lines.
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
                            .background(Color(hex: "#1C1C1E").opacity(0.4))
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 35. Expect BB40010. The text that a person typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Nickname")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Nickname", text: .constant("Sunny traveler"))
                            .textContentType(.nickname)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 36. Expect BB40011. The text that a person typed.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Middle name")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Middle name", text: .constant("Robin"))
                            .textContentType(.middleName)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 37. Expect BB40010. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Street address")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Street address", text: .constant(""), prompt: Text("Street and number").foregroundColor(.white))
                            .textContentType(.streetAddressLine1)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 38. Expect BB40011. A placeholder is real text and is not exempt.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Job title")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        TextField("Job title", text: .constant(""), prompt: Text("Your job title").foregroundColor(Color(hex: "#C7C7CC").opacity(0.7)))
                            .textContentType(.jobTitle)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 39. Expect BB40010. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("New password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        SecureField("New password", text: .constant(""), prompt: Text("Choose a password").foregroundColor(.white))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                            .border(.primary)
                            .srcLine()
                    }

                    // 40. Expect BB40011. The hint of a password field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Confirm password")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        SecureField("Confirm password", text: .constant(""), prompt: Text("Type it once more").foregroundColor(Color(hex: "#C7C7CC").opacity(0.7)))
                            .textContentType(.newPassword)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .padding(8)
                            .background(Color(.systemBackground))
                            .border(.primary)
                            .srcLine()
                    }

                    // 41. Expect BB40010. The search text. `.searchable` has no setting for its
                    // color, so apps that change it build the field like this.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Search beaches")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.white)
                                .accessibilityHidden(true)
                            TextField("Search beaches", text: .constant("Sandy bay"))
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                                .srcLine()
                        }
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .border(.primary)
                    }

                    // 42. Expect BB40011. The search text. `.searchable` has no setting for its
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
                        .background(Color(hex: "#1C1C1E").opacity(0.4))
                        .background(Color(.systemBackground))
                        .border(.primary)
                    }

                    // 43. Expect BB40010. The whole sentence and its link are in front of the
                    // photo.
                    Text("See the [tide tables](https://example.com/tides) before you sail.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .tint(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 44. Expect BB40011. Only the link is see-through. The rest of the sentence
                    // isn't.
                    Text("Check the [dress code](https://example.com/dress-code) before you go.")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primary)
                        .tint(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 45. Expect BB40010. A link on its own.
                    Link("View the route", destination: URL(string: "https://example.com/route")!)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 46. Expect BB40011. A link on its own.
                    Link("Report a problem", destination: URL(string: "https://example.com/problem")!)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 47. Expect BB40010. Only the last word is white.
                    Text("The next ferry leaves \(Text("soon").foregroundColor(.white))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(Color(hex: "#1C1C1E"))
                        .padding(12)
                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        .srcLine()

                    // 48. Expect BB40011. Only the last word is see-through.
                    Text("Your table is \(Text("ready").foregroundColor(Color(hex: "#C7C7CC").opacity(0.7)))")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primary)
                        .padding(6)
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 49. Expect BB40010. A button.
                    Button {
                    } label: {
                        Text("Start the tour")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    }
                    .srcLine()

                    // 50. Expect BB40011. A button.
                    Button {
                    } label: {
                        Text("Skip this step")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color(hex: "#1C1C1E").opacity(0.4))
                            .background(Color(.systemBackground))
                    }
                    .srcLine()

                    // 51. Expect BB40010. The button's own style draws the photo.
                    Button("Reserve a seat") {}
                        .buttonStyle(PhotoButtonStyle(photo: photo))
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .srcLine()

                    // 52. Expect BB40011. A button in a system style. The style draws the
                    // background.
                    Button("Send a postcard") {}
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.white)
                        .tint(Color(hex: "#1C1C1E").opacity(0.4))
                        .background(Color(.systemBackground))
                        .srcLine()

                    // 53. Expect BB40010. A button that opens a menu.
                    Menu {
                        Button("Audio guide") {}
                        Button("Printed guide") {}
                    } label: {
                        Text("Choose a guide")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    }
                    .srcLine()

                    // 54. Expect BB40011. A button that opens a menu.
                    Menu {
                        Button("Saturday") {}
                        Button("Sunday") {}
                    } label: {
                        Text("Choose a day")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                            .padding(6)
                            .background(Color(.systemBackground))
                    }
                    .srcLine()

                    // 55. Expect BB40010. The value of a picker in the menu style. `.segmented` has
                    // no setting for its text color.
                    Picker("Room", selection: .constant("Sea view")) {
                        Text("Sea view").tag("Sea view")
                        Text("City view").tag("City view")
                    }
                    .pickerStyle(.menu)
                    .tint(.white)
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 56. Expect BB40011. The value of a picker in the menu style. `.segmented` has
                    // no setting for its text color.
                    Picker("Bed", selection: .constant("Twin beds")) {
                        Text("Twin beds").tag("Twin beds")
                        Text("One bed").tag("One bed")
                    }
                    .pickerStyle(.menu)
                    .tint(Color(hex: "#C7C7CC").opacity(0.7))
                    .padding(2)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 57. Expect BB40010. The rows of a picker wheel.
                    Picker("Cabin", selection: .constant("Upper deck")) {
                        Text("Upper deck")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                            .tag("Upper deck")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 58. Expect BB40011. The rows of a picker wheel.
                    Picker("Seat", selection: .constant("Window side")) {
                        Text("Window side")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                            .tag("Window side")
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)
                    .padding(0)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 59. Expect BB40010. The title of the selected tab. SwiftUI has no setting for
                    // the others. iOS 27 draws glass between the photo and the title.
                    TabView {
                        Text("Welcome home")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Image(uiImage: photo).resizable().ignoresSafeArea().accessibilityHidden(true))
                            .tabItem { Label("Home", systemImage: "house") }
                        Text("Your map")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Image(uiImage: photo).resizable().ignoresSafeArea().accessibilityHidden(true))
                            .tabItem { Label("Map", systemImage: "map") }
                    }
                    .tint(.white)
                    .frame(height: 160)
                    .srcLine()

                    // 60. Expect BB40011. The title of the selected tab. SwiftUI has no setting for
                    // the others.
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
                    .tint(Color(hex: "#C7C7CC").opacity(0.7))
                    .frame(height: 160)
                    .srcLine()

                    // 61. Expect BB40010. A text in the navigation bar. SwiftUI moves it to the bar
                    // at the top of the screen.
                    NavigationStack {
                        Color(.systemBackground)
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Text("Trip")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.white)
                                        .fixedSize()
                                        .padding(12)
                                        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                                        .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 62. Expect BB40011. A text in the navigation bar. SwiftUI moves it to the bar
                    // at the top of the screen.
                    NavigationStack {
                        Color(.systemBackground)
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Text("Help")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                                        .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 63. Expect BB40010. A text button in the navigation bar. SwiftUI moves it to
                    // the bar at the top of the screen.
                    NavigationStack {
                        Color(.systemBackground)
                            .toolbar {
                                ToolbarItem(placement: .topBarLeading) {
                                    Button {
                                    } label: {
                                        Text("Save")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(.white)
                                            .fixedSize()
                                            .padding(12)
                                            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                                    }
                                    .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 64. Expect BB40011. A text button in the navigation bar. SwiftUI moves it to
                    // the bar at the top of the screen.
                    NavigationStack {
                        Color(.systemBackground)
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button {
                                    } label: {
                                        Text("Undo")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                                    }
                                    .srcLine()
                                }
                            }
                    }
                    .frame(height: 60)

                    // 65. Expect BB40010. A row of a list.
                    // 66. Expect BB40010. The header above it.
                    List {
                        Section {
                            Text("Rome in autumn")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                                .listRowBackground(Image(uiImage: photo).resizable().accessibilityHidden(true))
                                .srcLine()
                        } header: {
                            Text("Past trips")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(.white)
                                .padding(12)
                                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                                .srcLine()
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .scrollDisabled(true)
                    .frame(height: 150)
                    .background(Color(.systemBackground))

                    // 67. Expect BB40011. A row of a list.
                    // 68. Expect BB40011. The header above it.
                    List {
                        Section {
                            Text("Oslo in winter")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                                .listRowBackground(Color(hex: "#1C1C1E").opacity(0.4))
                                .srcLine()
                        } header: {
                            Text("Saved trips")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                                .background(Color(.systemBackground))
                                .textCase(nil)
                                .accessibilityAddTraits(.isHeader)
                                .srcLine()
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .scrollDisabled(true)
                    .frame(height: 120)
                    .background(Color(.systemBackground))

                    // 69. Expect BB40010. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Weather alerts")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 70. Expect BB40011. The label of a toggle.
                    Toggle(isOn: .constant(true)) {
                        Text("Quiet mode")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 71. Expect BB40010. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of guests")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .accessibilityValue("2")
                    .srcLine()

                    // 72. Expect BB40011. The label of a stepper.
                    Stepper(value: .constant(2), in: 1...9) {
                        Text("Number of bags")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .accessibilityValue("2")
                    .srcLine()

                    // 73. Expect BB40010. The label of a date picker. The date itself has no
                    // setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Arrival date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 74. Expect BB40011. The label of a date picker. The date itself has no
                    // setting for its color.
                    DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
                        Text("Departure date")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 75. Expect BB40010. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Loading the map")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 76. Expect BB40011. The label of a progress bar.
                    ProgressView(value: 0.4) {
                        Text("Sending photos")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 77. Expect BB40010. Text with an icon beside it.
                    Label {
                        Text("Lookout point")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    } icon: {
                        Image(systemName: "eye")
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 78. Expect BB40011. Text with an icon beside it.
                    Label {
                        Text("Silent zone")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    } icon: {
                        Image(systemName: "moon")
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 79. Expect BB40010. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Menu for today")
                        } label: {
                            Text("See the full menu")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.white)
                                .padding(12)
                                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                        }
                        .srcLine()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                    }
                    .frame(height: 100)

                    // 80. Expect BB40011. A link to another screen.
                    NavigationStack {
                        NavigationLink {
                            Text("Review details")
                        } label: {
                            Text("See all reviews")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                                .padding(6)
                                .background(Color(.systemBackground))
                        }
                        .srcLine()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                    }
                    .frame(height: 100)

                    // 81. Expect BB40010. The label of an expanding section.
                    DisclosureGroup {
                        Text("Sunscreen and a hat")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("What to bring")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 82. Expect BB40011. The label of an expanding section.
                    DisclosureGroup {
                        Text("Take bus number 4")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("How to get there")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 83. Expect BB40010. The title of a group box.
                    GroupBox {
                        Text("4 sailors")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("Your crew")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .backgroundStyle(ImagePaint(image: Image(uiImage: photo)))
                    .srcLine()

                    // 84. Expect BB40011. The title of a group box.
                    GroupBox {
                        Text("Deck 5")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } label: {
                        Text("Your cabin")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .backgroundStyle(.clear)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 85. Expect BB40010. The label of a color picker. iOS names every color picker
                    // "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $sailColor) {
                        Text("Sail color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 86. Expect BB40011. The label of a color picker. iOS names every color picker
                    // "Color". Combined with its label, this one has its own name.
                    ColorPicker(selection: $flagColor) {
                        Text("Flag color")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .srcLine()

                    // 87. Expect BB40010. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Fuel level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .gaugeStyle(.linearCapacity)
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 88. Expect BB40011. The label of a gauge.
                    Gauge(value: 0.4) {
                        Text("Water level")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    }
                    .gaugeStyle(.linearCapacity)
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 89. Expect BB40010. The value beside a label. The label has its own solid
                    // background.
                    LabeledContent {
                        Text("Opens at six")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    } label: {
                        Text("Boarding")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 90. Expect BB40011. The value beside a label. The label has its own solid
                    // background.
                    LabeledContent {
                        Text("One bag left")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    } label: {
                        Text("Luggage")
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    }
                    .padding(8)
                    .background(Color(.systemBackground))
                    .srcLine()

                    // 91. Expect BB40010. The message of an empty screen. Its title has its own
                    // solid background.
                    ContentUnavailableView {
                        Text("No tickets yet")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "#3D3D3D"))
                            .background(Color(hex: "#FFFFFF"))
                    } description: {
                        Text("Your tickets appear here")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.white)
                    }
                    .frame(height: 120)
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()

                    // 92. Expect BB40011. The message of an empty screen. Its title has its own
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
                    .background(Color(hex: "#1C1C1E").opacity(0.4))
                    .background(Color(.systemBackground))
                    .srcLine()

                    LargeTextRows(photo: photo)
                }
                .padding()
            }
            .navigationTitle("Composited Contrast (Fail)")
        }
    }
}

/// Rows 93 to 164: large text, BB40014 and BB40016.
private struct LargeTextRows: View {
    let photo: UIImage
    /// The app learns this while it runs.
    @State private var daysLate = 2
    @State private var wallColor = Color.blue
    @State private var doorColor = Color.red

    var body: some View {
        // MARK: Checks by a person: large text over an image, BB40014

        // 93. Expect BB40014. A layer over the photo makes it darker, but not enough.
        Text("A quiet village")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(12)
            .background(Color.black.opacity(0.2))
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 94. Expect BB40014. The text is an overlay of the photo itself.
        Image(uiImage: photo)
            .accessibilityHidden(true)
            .overlay {
                Text("The stone bridge")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
            }
            .srcLine()

        // 95. Expect BB40014. The photo belongs to the card, not to the text.
        ZStack {
            Image(uiImage: photo)
                .accessibilityHidden(true)
            VStack {
                Text("Evening in the park")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
            }
            .padding(12)
        }
        .srcLine()

        // 96. Expect BB40014. A gradient is like a photo: the color behind the letters changes.
        Text("Lights of the city")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(12)
            .background(
                LinearGradient(
                    colors: [Color(hex: "#FF9F0A"), Color(hex: "#FFD60A")],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .srcLine()

        // 97. Expect BB40014. The photo fills the background as a pattern.
        Text("Leaves on the path")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(12)
            .background(ImagePaint(image: Image(uiImage: photo)))
            .srcLine()

        // 98. Expect BB40014. Heavy is bolder than bold, so 14pt is large text.
        Text("Staff favorites")
            .font(.system(size: 14, weight: .heavy))
            .foregroundColor(.white)
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 99. Expect BB40014. The other way to ask for bold text.
        Text("Only this month")
            .font(.system(size: 14))
            .bold()
            .foregroundColor(.white)
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 100. Expect BB40014. The title style is large text at every text size.
        Text("Old castle")
            .font(.title)
            .foregroundColor(.white)
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 101. Expect BB40014. A font from its name and size.
        Text("The clock tower")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(.white)
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 102. Expect BB40014. The app decides while it runs whether to show the photo.
        Text("The show is sold out")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(12)
            .background {
                if daysLate > 0 {
                    Image(uiImage: photo).resizable().accessibilityHidden(true)
                }
            }
            .srcLine()

        // MARK: Checks by a person: large text with opacity, BB40016

        // 103. Expect BB40016. The page shows through the background of the text.
        Text("Three rooms are free")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(6)
            .background(Color(hex: "#1C1C1E").opacity(0.4))
            .background(Color(.systemBackground))
            .srcLine()

        // 104. Expect BB40016. The opacity belongs to the text view, not to its color.
        Text("Updated an hour ago")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#C7C7CC"))
            .padding(6)
            .opacity(0.7)
            .background(Color(.systemBackground))
            .srcLine()

        // 105. Expect BB40016. The opacity belongs to the stack around the text.
        VStack {
            Text("Shared with the team")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC"))
        }
        .padding(6)
        .opacity(0.7)
        .background(Color(.systemBackground))
        .srcLine()

        // 106. Expect BB40016. The page shows through both layers.
        Text("Snow is expected")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(6)
            .background(Color(hex: "#1C1C1E").opacity(0.2))
            .padding(6)
            .background(Color(hex: "#1C1C1E").opacity(0.25))
            .background(Color(.systemBackground))
            .srcLine()

        // 107. Expect BB40016. The opacity is a part of the color.
        Text("Free for students")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(white: 0.78, opacity: 0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 108. Expect BB40016. Heavy is bolder than bold, so 14pt is large text.
        Text("Members only")
            .font(.system(size: 14, weight: .heavy))
            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 109. Expect BB40016. The other way to ask for bold text.
        Text("Last chance")
            .font(.system(size: 14))
            .bold()
            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 110. Expect BB40016. The title style is large text at every text size.
        Text("Good morning")
            .font(.title)
            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 111. Expect BB40016. A font from its name and size.
        Text("A letter for you")
            .font(.custom("Georgia", fixedSize: 18))
            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 112. Expect BB40016. The app decides while it runs how see-through the text is.
        Text("Your trial has ended")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#C7C7CC"))
            .padding(6)
            .opacity(daysLate > 0 ? 0.7 : 1)
            .background(Color(.systemBackground))
            .srcLine()

        // MARK: Checks by a person: the other components, BB40014 and BB40016

        // 113. Expect BB40014. A text box with several lines.
        VStack(alignment: .leading, spacing: 4) {
            Text("Garden diary")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextEditor(text: .constant("Water the roses first"))
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .scrollContentBackground(.hidden)
                .frame(width: 260, height: 44)
                .accessibilityLabel("Garden diary")
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 114. Expect BB40016. A text box with several lines.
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
                .background(Color(hex: "#1C1C1E").opacity(0.4))
                .background(Color(.systemBackground))
                .border(.primary)
                .srcLine()
        }

        // 115. Expect BB40014. The text that a person typed.
        VStack(alignment: .leading, spacing: 4) {
            Text("Display name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Display name", text: .constant("Quiet reader"))
                .textContentType(.nickname)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 116. Expect BB40016. The text that a person typed.
        VStack(alignment: .leading, spacing: 4) {
            Text("Family name")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Family name", text: .constant("Garcia"))
                .textContentType(.familyName)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                .padding(8)
                .background(Color(.systemBackground))
                .border(.primary)
                .srcLine()
        }

        // 117. Expect BB40014. A placeholder is real text and is not exempt.
        VStack(alignment: .leading, spacing: 4) {
            Text("Town")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Town", text: .constant(""), prompt: Text("Town or village").foregroundColor(.white))
                .textContentType(.addressCity)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 118. Expect BB40016. A placeholder is real text and is not exempt.
        VStack(alignment: .leading, spacing: 4) {
            Text("Company")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            TextField("Company", text: .constant(""), prompt: Text("Your company name").foregroundColor(Color(hex: "#C7C7CC").opacity(0.7)))
                .textContentType(.organizationName)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(.systemBackground))
                .border(.primary)
                .srcLine()
        }

        // 119. Expect BB40014. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Password", text: .constant(""), prompt: Text("Enter your password").foregroundColor(.white))
                .textContentType(.password)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                .border(.primary)
                .srcLine()
        }

        // 120. Expect BB40016. The hint of a password field.
        VStack(alignment: .leading, spacing: 4) {
            Text("Old password")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
            SecureField("Old password", text: .constant(""), prompt: Text("Your old password").foregroundColor(Color(hex: "#C7C7CC").opacity(0.7)))
                .textContentType(.password)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .padding(8)
                .background(Color(.systemBackground))
                .border(.primary)
                .srcLine()
        }

        // 121. Expect BB40014. The search text. `.searchable` has no setting for its color, so apps
        // that change it build the field like this.
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white)
                .accessibilityHidden(true)
            TextField("Search books", text: .constant("Winter tales"))
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .srcLine()
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .border(.primary)

        // 122. Expect BB40016. The search text. `.searchable` has no setting for its color, so apps
        // that change it build the field like this.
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
        .background(Color(hex: "#1C1C1E").opacity(0.4))
        .background(Color(.systemBackground))
        .border(.primary)

        // 123. Expect BB40014. The whole sentence and its link are in front of the photo.
        Text("Read the [floor plan](https://example.com/floor-plan) before you visit.")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .tint(.white)
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 124. Expect BB40016. Only the link is see-through. The rest of the sentence isn't.
        Text("Check the [bus times](https://example.com/bus-times) before you leave.")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.primary)
            .tint(Color(hex: "#C7C7CC").opacity(0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 125. Expect BB40014. A link on its own.
        Link("View the gallery", destination: URL(string: "https://example.com/gallery")!)
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 126. Expect BB40016. A link on its own.
        Link("Report a mistake", destination: URL(string: "https://example.com/mistake")!)
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 127. Expect BB40014. Only the last word is white.
        Text("The next show starts \(Text("early").foregroundColor(.white))")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(Color(hex: "#1C1C1E"))
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            .srcLine()

        // 128. Expect BB40016. Only the last word is see-through.
        Text("Your order is \(Text("complete").foregroundColor(Color(hex: "#C7C7CC").opacity(0.7)))")
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.primary)
            .padding(6)
            .background(Color(.systemBackground))
            .srcLine()

        // 129. Expect BB40014. A button.
        Button {
        } label: {
            Text("Start the quiz")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        }
        .srcLine()

        // 130. Expect BB40016. A button.
        Button {
        } label: {
            Text("Ask me later")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Color(hex: "#1C1C1E").opacity(0.4))
                .background(Color(.systemBackground))
        }
        .srcLine()

        // 131. Expect BB40014. The button's own style draws the photo.
        Button("Book a table") {}
            .buttonStyle(PhotoButtonStyle(photo: photo))
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .srcLine()

        // 132. Expect BB40016. A button in a system style. The style draws the background.
        Button("Send a gift card") {}
            .buttonStyle(.borderedProminent)
            .font(.system(size: 18, weight: .regular))
            .foregroundColor(.white)
            .tint(Color(hex: "#1C1C1E").opacity(0.4))
            .background(Color(.systemBackground))
            .srcLine()

        // 133. Expect BB40014. A button that opens a menu.
        Menu {
            Button("English") {}
            Button("Spanish") {}
        } label: {
            Text("Choose a language")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .padding(12)
                .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        }
        .srcLine()

        // 134. Expect BB40016. A button that opens a menu.
        Menu {
            Button("Small") {}
            Button("Medium") {}
        } label: {
            Text("Choose a size")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                .padding(6)
                .background(Color(.systemBackground))
        }
        .srcLine()

        // 135. Expect BB40014. The rows of a picker wheel.
        Picker("Hall", selection: .constant("Concert hall")) {
            Text("Concert hall")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
                .tag("Concert hall")
        }
        .pickerStyle(.wheel)
        .frame(height: 120)
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 136. Expect BB40016. The rows of a picker wheel.
        Picker("Entrance", selection: .constant("North gate")) {
            Text("North gate")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                .tag("North gate")
        }
        .pickerStyle(.wheel)
        .frame(height: 120)
        .padding(0)
        .background(Color(.systemBackground))
        .srcLine()

        // 137. Expect BB40014. A row of a list.
        // 138. Expect BB40014. The header above it.
        List {
            Section {
                Text("Paris in spring")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .listRowBackground(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .srcLine()
            } header: {
                Text("City breaks")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
                    .srcLine()
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .frame(height: 150)
        .background(Color(.systemBackground))

        // 139. Expect BB40016. A row of a list.
        // 140. Expect BB40016. The header above it.
        List {
            Section {
                Text("Kyoto in summer")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .listRowBackground(Color(hex: "#1C1C1E").opacity(0.4))
                    .srcLine()
            } header: {
                Text("Train trips")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    .background(Color(.systemBackground))
                    .textCase(nil)
                    .accessibilityAddTraits(.isHeader)
                    .srcLine()
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .frame(height: 120)
        .background(Color(.systemBackground))

        // 141. Expect BB40014. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Concert alerts")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 142. Expect BB40016. The label of a toggle.
        Toggle(isOn: .constant(true)) {
            Text("Night mode")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 143. Expect BB40014. The label of a stepper.
        Stepper(value: .constant(2), in: 1...9) {
            Text("Number of tickets")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .accessibilityValue("2")
        .srcLine()

        // 144. Expect BB40016. The label of a stepper.
        Stepper(value: .constant(2), in: 1...9) {
            Text("Number of copies")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .accessibilityValue("2")
        .srcLine()

        // 145. Expect BB40014. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Opening date")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 146. Expect BB40016. The label of a date picker. The date itself has no setting for its
        // color.
        DatePicker(selection: .constant(Date(timeIntervalSince1970: 0)), displayedComponents: .date) {
            Text("Closing date")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 147. Expect BB40014. The label of a progress bar.
        ProgressView(value: 0.4) {
            Text("Loading the song")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 148. Expect BB40016. The label of a progress bar.
        ProgressView(value: 0.4) {
            Text("Saving the file")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 149. Expect BB40014. Text with an icon beside it.
        Label {
            Text("Picnic area")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        } icon: {
            Image(systemName: "leaf")
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 150. Expect BB40016. Text with an icon beside it.
        Label {
            Text("Reading room")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        } icon: {
            Image(systemName: "book")
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 151. Expect BB40014. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Program for today")
            } label: {
                Text("See the full program")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
            }
            .srcLine()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemBackground))
        }
        .frame(height: 100)

        // 152. Expect BB40016. A link to another screen.
        NavigationStack {
            NavigationLink {
                Text("Award details")
            } label: {
                Text("See all awards")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
                    .padding(6)
                    .background(Color(.systemBackground))
            }
            .srcLine()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemBackground))
        }
        .frame(height: 100)

        // 153. Expect BB40014. The label of an expanding section.
        DisclosureGroup {
            Text("Comfortable shoes")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } label: {
            Text("What to wear")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 154. Expect BB40016. The label of an expanding section.
        DisclosureGroup {
            Text("Behind the station")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } label: {
            Text("Where to park")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 155. Expect BB40014. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your team")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .backgroundStyle(ImagePaint(image: Image(uiImage: photo)))
        .srcLine()

        // 156. Expect BB40016. The title of a group box.
        GroupBox {
            Divider()
        } label: {
            Text("Your studio")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .backgroundStyle(.clear)
        .background(Color(.systemBackground))
        .srcLine()

        // 157. Expect BB40014. The label of a color picker. iOS names every color picker "Color".
        // Combined with its label, this one has its own name.
        ColorPicker(selection: $wallColor) {
            Text("Wall color")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 158. Expect BB40016. The label of a color picker. iOS names every color picker "Color".
        // Combined with its label, this one has its own name.
        ColorPicker(selection: $doorColor) {
            Text("Door color")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .srcLine()

        // 159. Expect BB40014. The label of a gauge.
        Gauge(value: 0.4) {
            Text("Battery level")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .gaugeStyle(.linearCapacity)
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 160. Expect BB40016. The label of a gauge.
        Gauge(value: 0.4) {
            Text("Sound level")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        }
        .gaugeStyle(.linearCapacity)
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 161. Expect BB40014. The value beside a label. The label has its own solid background.
        LabeledContent {
            Text("Closes at nine")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        } label: {
            Text("Museum")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        }
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 162. Expect BB40016. The value beside a label. The label has its own solid background.
        LabeledContent {
            Text("Two seats free")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(Color(hex: "#C7C7CC").opacity(0.7))
        } label: {
            Text("Theater")
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        }
        .padding(8)
        .background(Color(.systemBackground))
        .srcLine()

        // 163. Expect BB40014. The message of an empty screen. Its title has its own solid
        // background.
        ContentUnavailableView {
            Text("No photos yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(hex: "#3D3D3D"))
                .background(Color(hex: "#FFFFFF"))
        } description: {
            Text("Your photos appear here")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white)
        }
        .frame(height: 120)
        .padding(12)
        .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
        .srcLine()

        // 164. Expect BB40016. The message of an empty screen. Its title has its own solid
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
        .background(Color(hex: "#1C1C1E").opacity(0.4))
        .background(Color(.systemBackground))
        .srcLine()
    }
}

/// Draws a photo behind the title of a button.
private struct PhotoButtonStyle: ButtonStyle {
    let photo: UIImage

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(12)
            .background(Image(uiImage: photo).resizable().accessibilityHidden(true))
    }
}


#Preview {
    AccessibleTextContrastCompositedFail()
}
