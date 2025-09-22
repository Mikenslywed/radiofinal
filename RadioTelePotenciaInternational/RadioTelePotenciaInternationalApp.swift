import SwiftUI

@main
struct RadioTelePotenciaInternationalApp: App {
    @StateObject var radioPlayer = RadioPlayerManager()
    @State private var showSplash = true

    var body: some Scene {
        WindowGroup {
            if showSplash {
                SplashView()
                    .onAppear {
                        // Oculta el splash después de 2 segundos
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                showSplash = false
                            }
                        }
                    }
            } else {
                ContentView()
                    .environmentObject(radioPlayer)
            }
        }
    }
}

