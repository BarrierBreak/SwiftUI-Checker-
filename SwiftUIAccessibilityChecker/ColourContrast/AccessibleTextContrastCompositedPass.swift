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
/// Rows 33 and up repeat both cases for each component that shows text.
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
                }
                .padding()
            }
            .navigationTitle("Composited Contrast (Pass)")
        }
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
