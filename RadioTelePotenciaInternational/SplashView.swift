import SwiftUI

struct SplashView: View {
    @State private var scale: CGFloat = 0.6
    @State private var isActive = false

    var body: some View {
        ZStack {
            // Fondo degradado
            LinearGradient(gradient: Gradient(colors: [Color.blue, Color.green, Color.purple, Color.white]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                // Logo
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .scaleEffect(scale)
                    .onAppear {
                        withAnimation(.easeInOut(duration: 1.5)) {
                            scale = 1.0
                        }
                    }

                // Nombre en dos líneas con negrita
                VStack {
                    Text("Radio Tele Potencia")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    Text("International")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)
                }
                .scaleEffect(scale)
                .onAppear {
                    withAnimation(.easeInOut(duration: 1.5)) {
                        scale = 1.0
                    }
                }
            }
        }
        // Después de 2.5s pasa al ContentView
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                withAnimation {
                    isActive = true
                }
            }
        }
        .fullScreenCover(isPresented: $isActive) {
            ContentView()
        }
    }
}

