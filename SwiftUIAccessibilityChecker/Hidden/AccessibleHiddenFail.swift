import SwiftUI

struct AccessibleHiddenFail: View {
    @State private var alwaysHide = true

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // 1. Text button hidden directly.
                    Button("Save changes") {}
                        .buttonStyle(.borderedProminent)
                        .accessibilityHidden(true)
                        .srcLine()

                    // 2. Icon button hidden directly (label present).
                    Button {
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 28))
                    }
                    .accessibilityLabel("Share")
                    .accessibilityHidden(true)
                    .srcLine()

                    // 3. Button inside a hidden container.
                    HStack(spacing: 16) {
                        Text("Need help?")
                        Button("Contact support") {}
                            .srcLine()
                    }
                    .accessibilityHidden(true)

                    // 4. Button swallowed by a container that ignores children.
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Newsletter")
                        Button("Subscribe") {}
                            .buttonStyle(.bordered)
                            .srcLine()
                    }
                    .accessibilityElement(children: .ignore)

                    // 5. Primary submit action hidden.
                    Button("Submit") {}
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                        .accessibilityHidden(true)
                        .srcLine()

                    // 6. Button in an overlay, hidden.
                    Color.gray.opacity(0.15)
                        .frame(height: 90)
                        .overlay(alignment: .center) {
                            Button("Dismiss") {}
                                .buttonStyle(.bordered)
                                .accessibilityHidden(true)
                                .srcLine()
                        }

                    // 7. Toolbar button hidden (see .toolbar below).
                    Text("Toolbar button \"Edit\" is hidden from VoiceOver.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .srcLine()   // visible element: ties this screen to this file for the hidden-control rule

                    // 8. Hidden through a flag that is always true.
                    Button("Delete account") {}
                        .buttonStyle(.bordered)
                        .tint(.red)
                        .accessibilityHidden(alwaysHide)
                        .srcLine()
                }
                .padding(24)
            }
            .background(Color.white)
            .navigationTitle("HiddenFail")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Edit") {}
                        .accessibilityHidden(true)
                        .srcLine()
                }
            }
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    AccessibleHiddenFail()
}
