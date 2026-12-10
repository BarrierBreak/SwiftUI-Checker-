import SwiftUI


struct AccessibleNonTextContrastFail: View {
    @State private var isOn = true
 
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // 1. Icon-only Button — #D3D3D3 on white = 1.5:1
                    Button {
                    } label: {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#D3D3D3"))
                    }
                    .accessibilityLabel("Favourite")
                    .srcLine()
 
                    // 2. Icon-only Button — #CCCCCC on white = 1.61:1
                    Button {
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#CCCCCC"))
                    }
                    .accessibilityLabel("Share")
                    .srcLine()
 
                    // 3. Icon-only Button — #FFC9C9 on white = 1.43:1
                    Button {
                    } label: {
                        Image(systemName: "trash")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#FFC9C9"))
                    }
                    .accessibilityLabel("Delete")
                    .srcLine()
 
                    // 4. Icon on filled background — white on #9DB8E8 = 2.01:1
                    Button {
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(Color(hex: "#FFFFFF"))
                            .frame(width: 56, height: 56)
                            .background(Color(hex: "#9DB8E8"))
                            .clipShape(Circle())
                    }
                    .accessibilityLabel("Add")
                    .srcLine()
 
                    // 5. Icon Toggle — #D9D9D9 on white = 1.41:1
                    Toggle(isOn: $isOn) {
                        Image(systemName: "bell.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#D9D9D9"))
                    }
                    .toggleStyle(.button)
                    .tint(.clear)
                    .accessibilityLabel("Notifications")
                    .srcLine()
 
                    // 6. Icon-only Menu — #CFE3F7 on white = 1.3:1
                    Menu {
                        Button("Edit") {}
                        Button("Duplicate") {}
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#CFE3F7"))
                    }
                    .accessibilityLabel("More options")
                    .srcLine()
 
                    // 7. Icon-only NavigationLink — #DDDDDD on white = 1.35:1
                    NavigationLink {
                        Text("Settings")
                    } label: {
                        Image(systemName: "gearshape")
                            .font(.system(size: 28))
                            .foregroundStyle(Color(hex: "#DDDDDD"))
                    }
                    .accessibilityLabel("Settings")
                    .srcLine()
 
                    // 8. Icon on grey chip — #E0E0E0 on #F0F0F0 = 1.12:1
                    Button {
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 24))
                            .foregroundStyle(Color(hex: "#E0E0E0"))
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
            .navigationTitle("NonTextContrastFail")
        }
        .preferredColorScheme(.light)
    }
}
 
#Preview {
    AccessibleNonTextContrastFail()
}
