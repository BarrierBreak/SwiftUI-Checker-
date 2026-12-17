import SwiftUI
 
/// MISSING VISUAL LABEL FOR FORM FIELD — Fail tier (SwiftUI).
///
/// WCAG 2.1 SC 3.3.2 Labels or Instructions (Level A) and
/// SC 1.3.1 Info and Relationships (Level A).
///
/// Rule: every form field needs a label people can SEE, which stays visible
/// while they type. A placeholder, an icon, a hidden label, or an
/// accessibilityLabel that only VoiceOver hears is not a visible label.
///
/// Every field has an accessibility name, so VoiceOver users get a name;
/// only the VISIBLE label is missing.
///
/// Elements covered (8):
///   VL-FAIL-01  TextField     "Full name"      placeholder only; it disappears once you type     → Fail
///   VL-FAIL-02  TextField     "Email"          pre-filled value, no label, no placeholder        → Fail
///   VL-FAIL-03  TextField     "Phone"          .accessibilityLabel only, nothing visible         → Fail
///   VL-FAIL-04  SecureField   "Password"       lock icon only, no text label                     → Fail
///   VL-FAIL-05  TextEditor    "Delivery notes" multi-line box with no label                      → Fail
///   VL-FAIL-06  Toggle        "Email updates"  label removed with .labelsHidden()                → Fail
///   VL-FAIL-07  Slider        "Tip amount"     Slider's own label is not shown on iOS            → Fail
///   VL-CTRL-08  TextField     "City"           visible Text label above the field                → no row
///
/// Reported as: BB40093 "Missing visual label for form control" (Fail) for 01–07, nothing for 08.
/// Judged from source (SWIFTUI_FIELD_NO_VISIBLE_LABEL).
struct AccessibleFormLabelFail: View {
    @State private var fullName = ""
    @State private var email = "asha@example.com"
    @State private var phone = ""
    @State private var password = ""
    @State private var notes = ""
    @State private var emailUpdates = true
    @State private var tip = 20.0
    @State private var city = "Mumbai"
 
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
 
                    // 01 — ❌ FAIL: placeholder is the only label; it disappears once you type.
                    TextField("Full name", text: $fullName)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("VL-FAIL-01")
                        .srcLine()
 
                    // 02 — ❌ FAIL: pre-filled value, no label and no placeholder.
                    TextField("", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .accessibilityLabel("Email")
                        .accessibilityIdentifier("VL-FAIL-02")
                        .srcLine()
 
                    // 03 — ❌ FAIL: VoiceOver hears "Phone", but nothing on screen says so.
                    TextField("", text: $phone)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.phonePad)
                        .accessibilityLabel("Phone")
                        .accessibilityIdentifier("VL-FAIL-03")
                        .srcLine()
 
                    // 04 — ❌ FAIL: a lock icon is the only hint; no text label.
                    HStack(spacing: 8) {
                        Image(systemName: "lock.fill")
                            .foregroundStyle(.secondary)
                            .accessibilityHidden(true)
                        SecureField("", text: $password)
                            .accessibilityLabel("Password")
                            .accessibilityIdentifier("VL-FAIL-04")
                            .srcLine()
                    }
                    .padding(10)
                    .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(.systemGray3)))
 
                    // 05 — ❌ FAIL: multi-line text box with no label.
                    TextEditor(text: $notes)
                        .frame(height: 80)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(.systemGray3)))
                        .accessibilityLabel("Delivery notes")
                        .accessibilityIdentifier("VL-FAIL-05")
                        .srcLine()
 
                    // 06 — ❌ FAIL: the toggle's label is hidden from view with .labelsHidden().
                    //      VoiceOver still hears "Email updates"; sighted users see only a switch.
                    Toggle("Email updates", isOn: $emailUpdates)
                        .labelsHidden()
                        .accessibilityIdentifier("VL-FAIL-06")
                        .srcLine()
 
                    // 07 — ❌ FAIL: a Slider's label is used for VoiceOver but is not drawn on iOS.
                    Slider(value: $tip, in: 0...100) {
                        Text("Tip amount")
                    }
                    .accessibilityIdentifier("VL-FAIL-07")
                    .srcLine()
 
                    // 08 — Control: a visible label above the field.
                    VStack(alignment: .leading, spacing: 4) {
                        Text("City")
                            .font(.subheadline)
                            .accessibilityHidden(true) // the field carries the name
                        TextField("City", text: $city)
                            .textFieldStyle(.roundedBorder)
                            .accessibilityIdentifier("VL-CTRL-08")
                            .srcLine()
                    }
                }
                .padding(16)
            }
            .navigationTitle("FormLabelFail")
        }
    }
}
 
#Preview {
    AccessibleFormLabelFail()
}
