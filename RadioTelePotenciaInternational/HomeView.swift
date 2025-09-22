import SwiftUI
import AVFoundation
import MediaPlayer

struct HomeView: View {
    @State private var neonOn = false
    @State private var showEqualizer = false
    
    private let radioURL = "https://stream.zeno.fm/7ugcxn7uk2zuv"
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Fondo degradado agradable
                LinearGradient(
                    gradient: Gradient(colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // Efecto aurora suave
                AuroraView()
                    .blendMode(.screen)
                    .opacity(0.5)
                    .ignoresSafeArea()
                
                VStack {
                    Spacer().frame(height: geo.size.height * 0.06)
                    
                    // Logo redondo con borde neón
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: min(geo.size.width * 0.45, 220))
                        .clipShape(Circle())
                        .shadow(color: Color.purple.opacity(0.45), radius: 18, x: 0, y: 8)
                        .scaleEffect(neonOn ? 1.04 : 0.96)
                        .overlay(
                            Circle()
                                .stroke(
                                    LinearGradient(colors: [Color.purple, Color.green, Color.blue],
                                                   startPoint: .leading,
                                                   endPoint: .trailing),
                                    lineWidth: neonOn ? 6 : 2
                                )
                                .blur(radius: 8)
                                .opacity(0.7)
                                .padding(-8)
                        )
                        .animation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true), value: neonOn)
                    
                    Spacer().frame(height: geo.size.height * 0.04)
                    
                    // Textos de bienvenida
                    VStack(spacing: 6) {
                        Text("Welcome to")
                            .font(.system(size: 18, weight: .regular))
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text("Radio Tele Potencia")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundStyle(LinearGradient(colors: [Color.white, Color.purple, Color.green],
                                                            startPoint: .leading, endPoint: .trailing))
                            .shadow(color: Color.purple.opacity(0.6), radius: 6, x: 0, y: 4)
                        
                        Text("International")
                            .font(.system(size: 20, weight: .regular))
                            .foregroundColor(.white.opacity(0.95))
                    }
                    .multilineTextAlignment(.center)
                    .padding(.top, 12)
                    
                    Spacer()
                    
                    Text("Your favorite radio station")
                        .font(.footnote)
                        .foregroundColor(.white.opacity(0.95))
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.2))
                        .cornerRadius(12)
                        .padding(.bottom, 10)
                    
                    // Ecualizador animado
                    if showEqualizer {
                        EqualizerView()
                            .frame(height: 40)
                            .padding(.bottom, 12)
                    }
                    
                    // Botón circular Play/Pause
                    Button(action: toggleRadio) {
                        Image(systemName: RadioPlayerManager.shared.isPlaying ? "pause.fill" : "play.fill")
                            .foregroundColor(.white)
                            .font(.system(size: 28, weight: .bold))
                            .frame(width: 70, height: 70)
                            .background(
                                LinearGradient(colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.8)],
                                               startPoint: .topLeading,
                                               endPoint: .bottomTrailing)
                            )
                            .clipShape(Circle())
                            .shadow(color: Color.black.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.bottom, geo.safeAreaInsets.bottom + 25)
                }
                .frame(maxWidth: .infinity)
                .onAppear {
                    neonOn = true
                    configureAudioSession()
                    setupNowPlaying()
                }
            }
        }
    }
    
    // MARK: - Funciones
    private func toggleRadio() {
        if RadioPlayerManager.shared.isPlaying {
            RadioPlayerManager.shared.stop()
            showEqualizer = false
        } else {
            RadioPlayerManager.shared.playStream(url: radioURL)
            showEqualizer = true
        }
        setupNowPlaying()
    }
    
    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Error AVAudioSession: \(error)")
        }
    }
    
    private func setupNowPlaying() {
        guard let logo = UIImage(named: "logo") else { return }
        let artwork = MPMediaItemArtwork(boundsSize: CGSize(width: 300, height: 300)) { _ in logo }
        
        let nowPlayingInfo: [String: Any] = [
            MPMediaItemPropertyTitle: "Radio Tele Potencia",
            MPMediaItemPropertyArtist: "International",
            MPMediaItemPropertyArtwork: artwork,
            MPNowPlayingInfoPropertyPlaybackRate: 1.0
        ]
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo
        
        let commandCenter = MPRemoteCommandCenter.shared()
        commandCenter.playCommand.addTarget { _ in
            if !RadioPlayerManager.shared.isPlaying {
                toggleRadio()
                return .success
            }
            return .commandFailed
        }
        commandCenter.pauseCommand.addTarget { _ in
            if RadioPlayerManager.shared.isPlaying {
                toggleRadio()
                return .success
            }
            return .commandFailed
        }
    }
}

// MARK: - EqualizerView
struct EqualizerView: View {
    @State private var bars: [CGFloat] = [0.4, 0.6, 0.8, 0.5, 0.7]
    
    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<bars.count, id: \.self) { i in
                RoundedRectangle(cornerRadius: 4)
                    .fill(LinearGradient(colors: [Color.green, Color.blue],
                                         startPoint: .top,
                                         endPoint: .bottom))
                    .frame(width: 6, height: 40 * bars[i])
            }
        }
        .onAppear {
            Timer.scheduledTimer(withTimeInterval: 0.35, repeats: true) { _ in
                bars = bars.map { _ in CGFloat.random(in: 0.3...1.0) }
            }
        }
    }
}

// MARK: - AuroraView
struct AuroraView: View {
    @State private var offset = CGSize.zero
    
    var body: some View {
        GeometryReader { _ in
            ZStack {
                RadialGradient(gradient: Gradient(colors: [Color.purple.opacity(0.2), Color.clear]),
                               center: .center, startRadius: 20, endRadius: 400)
                    .offset(x: offset.width - 120, y: offset.height - 100)
                    .blur(radius: 40)
                
                RadialGradient(gradient: Gradient(colors: [Color.green.opacity(0.12), Color.clear]),
                               center: .center, startRadius: 30, endRadius: 450)
                    .offset(x: -offset.width + 80, y: offset.height - 60)
                    .blur(radius: 60)
                
                RadialGradient(gradient: Gradient(colors: [Color.blue.opacity(0.10), Color.clear]),
                               center: .center, startRadius: 50, endRadius: 600)
                    .offset(x: offset.width - 40, y: -offset.height + 100)
                    .blur(radius: 80)
            }
        }
    }
}

#Preview {
    HomeView()
}
