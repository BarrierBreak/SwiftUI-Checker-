import SwiftUI
 
/// NON-TEXT CONTRAST — Pass tier (WCAG 2.1 SC 1.4.11 Non-text Contrast, AA).
///
/// Scope: interactive controls whose visible glyph is an ICON (SF Symbol).
/// Every control has an accessibility label and no visible text. Every icon
/// colour is above 4:1 against the colour next to it (needs only 3:1).
///
/// Elements covered (8) — none are defects:
///   1. Icon-only Button (favourite)            #595959 on #FFFFFF  7.0 : 1
///   2. Icon-only Button (share)                #666666 on #FFFFFF  5.74 : 1
///   3. Icon-only Button (delete)               #B00020 on #FFFFFF  7.3 : 1
///   4. Icon Button on filled background        #FFFFFF on #1F4E9E  7.9 : 1
///   5. Icon Toggle (.button style)             #333333 on #FFFFFF  12.6 : 1
///   6. Icon-only Menu (more options)           #1F4E9E on #FFFFFF  7.9 : 1
///   7. Icon-only NavigationLink (settings)     #444444 on #FFFFFF  9.7 : 1
///   8. Icon Button on grey chip                #333333 on #F0F0F0  11.1 : 1
///
/// Assumes the project provides `Color(hex:)` and `.srcLine()`.
struct AccessibleNonTextContrastPass: View {
    @State private var isOn = true
 
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // 1. Icon-only Button — #595959 on white = 7.0:1
                    Button {
                    } label: {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#595959"))
                    }
                    .accessibilityLabel("Favourite")
                    .srcLine()
 
                    // 2. Icon-only Button — #666666 on white = 5.74:1
                    Button {
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#666666"))
                    }
                    .accessibilityLabel("Share")
                    .srcLine()
 
                    // 3. Icon-only Button — #B00020 on white = 7.3:1
                    Button {
                    } label: {
                        Image(systemName: "trash")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#B00020"))
                    }
                    .accessibilityLabel("Delete")
                    .srcLine()
 
                    // 4. Icon on filled background — white on #1F4E9E = 7.9:1
                    Button {
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(Color(hex: "#FFFFFF"))
                            .frame(width: 56, height: 56)
                            .background(Color(hex: "#1F4E9E"))
                            .clipShape(Circle())
                    }
                    .accessibilityLabel("Add")
                    .srcLine()
 
                    // 5. Icon Toggle — #333333 on white = 12.6:1
                    Toggle(isOn: $isOn) {
                        Image(systemName: "bell.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#333333"))
                    }
                    .toggleStyle(.button)
                    .tint(.clear)
                    .accessibilityLabel("Notifications")
                    .srcLine()
 
                    // 6. Icon-only Menu — #1F4E9E on white = 7.9:1
                    Menu {
                        Button("Edit") {}
                        Button("Duplicate") {}
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#1F4E9E"))
                    }
                    .accessibilityLabel("More options")
                    .srcLine()
 
                    // 7. Icon-only NavigationLink — #444444 on white = 9.7:1
                    NavigationLink {
                        Text("Settings")
                    } label: {
                        Image(systemName: "gearshape")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#444444"))
                    }
                    .accessibilityLabel("Settings")
                    .srcLine()
 
                    // 8. Icon on grey chip — #333333 on #F0F0F0 = 11.1:1
                    Button {
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 24))
                            .foregroundStyle(Color(hex: "#333333"))
                            .frame(width: 56, height: 56)
                            .background(Color(hex: "#F0F0F0"))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .accessibilityLabel("Search")
                    .srcLine()
                }
                .padding(24)
            }
            .background(Color.white)
            .navigationTitle("NonTextContrastPass")
        }
        .preferredColorScheme(.light)
    }
}
 
#Preview {
    AccessibleNonTextContrastPass()
}
