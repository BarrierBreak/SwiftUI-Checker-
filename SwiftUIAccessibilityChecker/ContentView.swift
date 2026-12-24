//
//  ContentView.swift
//  SwiftUIAccessibilityChecker
//
//  Created by Azharuddin   on 30/07/26.
//
//  Navigation index for every example screen. The scan runner drives these same
//  screens headlessly via --a11y-scan (see SwiftUIA11yScanRunner); this list is
//  for opening them by hand to inspect with VoiceOver or the Accessibility
//  Inspector. Screens are grouped by ruleset, each with its Pass / Fail / Partial
//  variant.
//
//  Every row is labelled with the screen's own type name rather than "Pass" /
//  "Fail" / "Partial". Those three words repeated once per section gave four rows
//  reading "Pass" with nothing to tell them apart — the same string a VoiceOver
//  user hears four times, and the same string the scan report names as a screen
//  class. Naming each row after its type matches the UIKit index, where every
//  button already carries a distinct title, and makes a row line up directly with
//  the "Screen Class" it produces in the report and with the per-screen UI test
//  function of the same name.
//
//  A search bar at the top narrows the list: a row stays if its own title or its
//  section title contains the search text.
//

import SwiftUI

/// One example screen in the index.
private struct DemoScreen: Identifiable {
    let title: String
    let destination: () -> AnyView
    var id: String { title }

    init<V: View>(_ title: String, _ view: @autoclosure @escaping () -> V) {
        self.title = title
        self.destination = { AnyView(view()) }
    }
}

/// A group of example screens for one ruleset.
private struct DemoSection: Identifiable {
    let title: String
    let screens: [DemoScreen]
    var id: String { title }
}

struct ContentView: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredSections) { section in
                    Section(section.title) {
                        ForEach(section.screens) { screen in
                            NavigationLink(screen.title) { screen.destination() }
                        }
                    }
                }
            }
            .navigationTitle("Accessibility Examples")
            // `.always` keeps the search bar pinned instead of hiding it on scroll.
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search test cases"
            )
        }
    }

    /// Keeps a screen if its title or its section title contains the query
    /// (case- and accent-insensitive). Sections left with no screens are dropped.
    private var filteredSections: [DemoSection] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return Self.sections }

        return Self.sections.compactMap { section in
            let sectionMatches = section.title.localizedStandardContains(query)
            let screens = section.screens.filter {
                sectionMatches || $0.title.localizedStandardContains(query)
            }
            return screens.isEmpty ? nil : DemoSection(title: section.title, screens: screens)
        }
    }

    /// Every example screen, grouped by ruleset, in display order.
    @MainActor private static let sections: [DemoSection] = [
        DemoSection(title: "Accessible Name", screens: [
            DemoScreen("AccessibleNamePass", AccessibleNamePass()),
            DemoScreen("AccessibleNameFail", AccessibleNameFail()),
            DemoScreen("AccessibleNamePartial", AccessibleNamePartial()),
        ]),
        DemoSection(title: "Accessible Name — Extras", screens: [
            DemoScreen("AccessibleNameExtrasPass", AccessibleNameExtrasPass()),
            DemoScreen("AccessibleNameExtrasFail", AccessibleNameExtrasFail()),
            DemoScreen("AccessibleNameExtrasPartial", AccessibleNameExtrasPartial()),
        ]),
        DemoSection(title: "Native Role", screens: [
            DemoScreen("AccessibleNativeRolePass", AccessibleNativeRolePass()),
            DemoScreen("AccessibleNativeRoleFail", AccessibleNativeRoleFail()),
            DemoScreen("AccessibleNativeRolePartial", AccessibleNativeRolePartial()),
        ]),
        DemoSection(title: "Role", screens: [
            DemoScreen("AccessibleRolePass", AccessibleRolePass()),
            DemoScreen("AccessibleRoleFail", AccessibleRoleFail()),
            DemoScreen("AccessibleRolePartial", AccessibleRolePartial()),
        ]),
        DemoSection(title: "State", screens: [
            DemoScreen("AccessibleStatePass", AccessibleStatePass()),
            DemoScreen("AccessibleStateFail", AccessibleStateFail()),
            DemoScreen("AccessibleStatePartial", AccessibleStatePartial()),
        ]),
        DemoSection(title: "Keyboard", screens: [
            DemoScreen("AccessibleKeyboardPass", AccessibleKeyboardPass()),
            DemoScreen("AccessibleKeyboardFail", AccessibleKeyboardFail()),
            DemoScreen("AccessibleKeyboardPartial", AccessibleKeyboardPartial()),
            DemoScreen("AccessibleKeyboardControlPass", AccessibleKeyboardControlPass()),
            DemoScreen("AccessibleKeyboardControlPartial", AccessibleKeyboardControlPartial()),
            DemoScreen("AccessibleKeyboardControlFail", AccessibleKeyboardControlFail()),
            DemoScreen("AccessibleKeyboardLinkPass", AccessibleKeyboardLinkPass()),
            DemoScreen("AccessibleKeyboardLinkFail", AccessibleKeyboardLinkFail()),
            DemoScreen("AccessibleKeyboardLinkPartial", AccessibleKeyboardLinkPartial()),
        ]),
        DemoSection(title: "Target Size", screens: [
            DemoScreen("AccessibleTextResizePass", AccessibleTextResizePass()),
            DemoScreen("AccessibleTextResizeFail", AccessibleTextResizeFail()),
            DemoScreen("AccessibleTextResizePartial", AccessibleTextResizePartial()),
            DemoScreen("AccessibleTextClippingPass", AccessibleTextClippingPass()),
            DemoScreen("AccessibleTextClippingFail", AccessibleTextClippingFail()),
            DemoScreen("AccessibleTextClippingPartial", AccessibleTextClippingPartial()),
            DemoScreen("AccessibleTargetSizePass", AccessibleTargetSizePass()),
            DemoScreen("AccessibleTargetSizeFail", AccessibleTargetSizeFail()),
            DemoScreen("AccessibleTargetSizePartial", AccessibleTargetSizePartial()),
            DemoScreen("AccessibleHiddenPass", AccessibleHiddenPass()),
            DemoScreen("AccessibleHiddenFail", AccessibleHiddenFail()),
            DemoScreen("AccessibleHiddenPartial", AccessibleHiddenPartial()),
            DemoScreen("AccessibleLanguagePass", AccessibleLanguagePass()),
            DemoScreen("AccessibleLanguageFail", AccessibleLanguageFail()),
            DemoScreen("AccessibleLanguagePartial", AccessibleLanguagePartial()),
            DemoScreen("AccessibleMotionPass", AccessibleMotionPass()),
            DemoScreen("AccessibleMotionFail", AccessibleMotionFail()),
            DemoScreen("AccessibleMotionPartial", AccessibleMotionPartial()),
            DemoScreen("AccessibleImagesPass", AccessibleImagesPass()),
            DemoScreen("AccessibleImagesFail", AccessibleImagesFail()),
            DemoScreen("AccessibleImagesPartial", AccessibleImagesPartial()),
            DemoScreen("AccessibleReadingOrderPass", AccessibleReadingOrderPass()),
            DemoScreen("AccessibleReadingOrderFail", AccessibleReadingOrderFail()),
            DemoScreen("AccessibleReadingOrderPartial", AccessibleReadingOrderPartial()),
            DemoScreen("AccessibleFocusPass", AccessibleFocusPass()),
            DemoScreen("AccessibleFocusFail", AccessibleFocusFail()),
            DemoScreen("AccessibleFocusPartial", AccessibleFocusPartial()),
            DemoScreen("AccessibleLinkPass", AccessibleLinkPass()),
            DemoScreen("AccessibleLinkFail", AccessibleLinkFail()),
            DemoScreen("AccessibleLinkPartial", AccessibleLinkPartial()),
            DemoScreen("AccessibleRoleTraitPass", AccessibleRoleTraitPass()),
            DemoScreen("AccessibleRoleTraitFail", AccessibleRoleTraitFail()),
            DemoScreen("AccessibleRoleTraitPartial", AccessibleRoleTraitPartial()),
            DemoScreen("AccessibleStateTraitPass", AccessibleStateTraitPass()),
            DemoScreen("AccessibleStateTraitFail", AccessibleStateTraitFail()),
            DemoScreen("AccessibleStateTraitPartial", AccessibleStateTraitPartial()),
            DemoScreen("AccessibleButtonPass", AccessibleButtonPass()),
            DemoScreen("AccessibleButtonFail", AccessibleButtonFail()),
            DemoScreen("AccessibleButtonPartial", AccessibleButtonPartial()),
            DemoScreen("AccessibleFormLabelPass", AccessibleFormLabelPass()),
            DemoScreen("AccessibleFormLabelFail", AccessibleFormLabelFail()),
            DemoScreen("AccessibleFormLabelPartial", AccessibleFormLabelPartial()),
            DemoScreen("AccessibleCustomActionPass", AccessibleCustomActionPass()),
            DemoScreen("AccessibleCustomActionFail", AccessibleCustomActionFail()),
            DemoScreen("AccessibleCustomActionPartial", AccessibleCustomActionPartial()),
            DemoScreen("AccessibleTouchEventPass", AccessibleTouchEventPass()),
            DemoScreen("AccessibleTouchEventFail", AccessibleTouchEventFail()),
            DemoScreen("AccessibleTouchEventPartial", AccessibleTouchEventPartial()),
        ]),
        DemoSection(title: "Error message", screens: [
            DemoScreen("AccessibleErrorMessagePass", AccessibleErrorMessagePass()),
            DemoScreen("AccessibleErrorMessageFail", AccessibleErrorMessageFail()),
            DemoScreen("AccessibleErrorMessagePartial", AccessibleErrorMessagePartial()),
        ]),
        DemoSection(title: "Non-text contrast", screens: [
            DemoScreen("AccessibleNonTextContrastPass", AccessibleNonTextContrastPass()),
            DemoScreen("AccessibleNonTextContrastFail", AccessibleNonTextContrastFail()),
            DemoScreen("AccessibleNonTextContrastPartial", AccessibleNonTextContrastPartial()),
        ]),
        DemoSection(title: "Focus obscured", screens: [
            DemoScreen("AccessibleFocusObscuredPass", AccessibleFocusObscuredPass()),
            DemoScreen("AccessibleFocusObscuredFail", AccessibleFocusObscuredFail()),
            DemoScreen("AccessibleFocusObscuredPartial", AccessibleFocusObscuredPartial()),
        ]),
        DemoSection(title: "Modal", screens: [
            DemoScreen("AccessibleModalPass", AccessibleModalPass()),
            DemoScreen("AccessibleModalFail", AccessibleModalFail()),
            DemoScreen("AccessibleModalPartial", AccessibleModalPartial()),
        ]),
        DemoSection(title: "Tab control", screens: [
            DemoScreen("AccessibleTabControlPass", AccessibleTabControlPass()),
            DemoScreen("AccessibleTabControlFail", AccessibleTabControlFail()),
            DemoScreen("AccessibleTabControlPartial", AccessibleTabControlPartial()),
        ]),
        DemoSection(title: "Screen title", screens: [
            DemoScreen("AccessibleScreenTitlePass", AccessibleScreenTitlePass()),
            DemoScreen("AccessibleScreenTitleFail", AccessibleScreenTitleFail()),
            DemoScreen("AccessibleScreenTitlePartial", AccessibleScreenTitlePartial()),
        ]),
        DemoSection(title: "Orientation", screens: [
            DemoScreen("AccessibleOrientationPass", AccessibleOrientationPass()),
            DemoScreen("AccessibleOrientationFail", AccessibleOrientationFail()),
            DemoScreen("AccessibleOrientationPartial", AccessibleOrientationPartial()),
        ]),
        DemoSection(title: "Gesture keyboard", screens: [
            DemoScreen("AccessibleGestureKeyboardPass", AccessibleGestureKeyboardPass()),
            DemoScreen("AccessibleGestureKeyboardFail", AccessibleGestureKeyboardFail()),
            DemoScreen("AccessibleGestureKeyboardPartial", AccessibleGestureKeyboardPartial()),
        ]),
        DemoSection(title: "Autocomplete", screens: [
            DemoScreen("AccessibleAutocompletePass", AccessibleAutocompletePass()),
            DemoScreen("AccessibleAutocompleteFail", AccessibleAutocompleteFail()),
            DemoScreen("AccessibleAutocompletePartial", AccessibleAutocompletePartial()),
        ]),
        DemoSection(title: "Map text alternative", screens: [
            DemoScreen("AccessibleMapPass", AccessibleMapPass()),
            DemoScreen("AccessibleMapFail", AccessibleMapFail()),
            DemoScreen("AccessibleMapPartial", AccessibleMapPartial()),
        ]),
        DemoSection(title: "Adjustable value", screens: [
            DemoScreen("AccessibleAdjustableValuePass", AccessibleAdjustableValuePass()),
            DemoScreen("AccessibleAdjustableValueFail", AccessibleAdjustableValueFail()),
            DemoScreen("AccessibleAdjustableValuePartial", AccessibleAdjustableValuePartial()),
        ]),
        DemoSection(title: "Error suggestion", screens: [
            DemoScreen("AccessibleErrorSuggestionPass", AccessibleErrorSuggestionPass()),
            DemoScreen("AccessibleErrorSuggestionFail", AccessibleErrorSuggestionFail()),
            DemoScreen("AccessibleErrorSuggestionPartial", AccessibleErrorSuggestionPartial()),
        ]),
        DemoSection(title: "Modal screen reader", screens: [
            DemoScreen("AccessibleModalScreenReaderPass", AccessibleModalScreenReaderPass()),
            DemoScreen("AccessibleModalScreenReaderPartial", AccessibleModalScreenReaderPartial()),
            DemoScreen("AccessibleModalScreenReaderFail", AccessibleModalScreenReaderFail()),
        ]),
        DemoSection(title: "Modal keyboard", screens: [
            DemoScreen("AccessibleModalKeyboardPass", AccessibleModalKeyboardPass()),
            DemoScreen("AccessibleModalKeyboardPartial", AccessibleModalKeyboardPartial()),
            DemoScreen("AccessibleModalKeyboardFail", AccessibleModalKeyboardFail()),
        ]),
        DemoSection(title: "Loading contrast", screens: [
            DemoScreen("AccessibleLoadingContrastPass", AccessibleLoadingContrastPass()),
            DemoScreen("AccessibleLoadingContrastPartial", AccessibleLoadingContrastPartial()),
            DemoScreen("AccessibleLoadingContrastFail", AccessibleLoadingContrastFail()),
        ]),
        DemoSection(title: "Live region", screens: [
            DemoScreen("AccessibleLiveRegionPass", AccessibleLiveRegionPass()),
            DemoScreen("AccessibleLiveRegionPartial", AccessibleLiveRegionPartial()),
            DemoScreen("AccessibleLiveRegionFail", AccessibleLiveRegionFail()),
        ]),
        DemoSection(title: "Modal close", screens: [
            DemoScreen("AccessibleModalClosePass", AccessibleModalClosePass()),
            DemoScreen("AccessibleModalCloseFail", AccessibleModalCloseFail()),
            DemoScreen("AccessibleModalClosePartial", AccessibleModalClosePartial()),
        ]),
        DemoSection(title: "Language change", screens: [
            DemoScreen("AccessibleLanguageChangePass", AccessibleLanguageChangePass()),
            DemoScreen("AccessibleLanguageChangeFail", AccessibleLanguageChangeFail()),
            DemoScreen("AccessibleLanguageChangePartial", AccessibleLanguageChangePartial()),
        ]),
        DemoSection(title: "Focus order", screens: [
            DemoScreen("AccessibleFocusOrderPass", AccessibleFocusOrderPass()),
            DemoScreen("AccessibleFocusOrderFail", AccessibleFocusOrderFail()),
            DemoScreen("AccessibleFocusOrderPartial", AccessibleFocusOrderPartial()),
            DemoScreen("AccessibleFocusOrderRedirectFail", AccessibleFocusOrderRedirectFail()),
        ]),
        DemoSection(title: "Text Contrast", screens: [
            DemoScreen("AccessibleTextContrastPass", AccessibleTextContrastPass()),
            DemoScreen("AccessibleTextContrastFail", AccessibleTextContrastFail()),
            DemoScreen("AccessibleTextContrastPartial", AccessibleTextContrastPartial()),
        ]),
        DemoSection(title: "Composited Contrast", screens: [
            DemoScreen("AccessibleTextContrastCompositedPass", AccessibleTextContrastCompositedPass()),
            DemoScreen("AccessibleTextContrastCompositedFail", AccessibleTextContrastCompositedFail()),
            DemoScreen("AccessibleTextContrastCompositedPartial", AccessibleTextContrastCompositedPartial()),
        ]),
        DemoSection(title: "Interactive control", screens: [
            DemoScreen("AccessibleInteractiveControlPass", AccessibleInteractiveControlPass()),
            DemoScreen("AccessibleInteractiveControlFail", AccessibleInteractiveControlFail()),
            DemoScreen("AccessibleInteractiveControlPartial", AccessibleInteractiveControlPartial()),
        ]),
    ]
}

#Preview {
    ContentView()
}
