import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            // 🏠 Home
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }

            // 📺 TV (fusionado con Movies)
            TVView()
                .tabItem {
                    Image(systemName: "tv.fill")
                    Text("TV")
                }

            // ✉️ Contact
            ContactView()
                .tabItem {
                    Image(systemName: "envelope.fill")
                    Text("Contact")
                }

            // ℹ️ About
            AboutView()
                .tabItem {
                    Image(systemName: "info.circle.fill")
                    Text("About")
                }
        }
    }
}

#Preview {
    ContentView()
}
