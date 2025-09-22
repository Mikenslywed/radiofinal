import SwiftUI
import AVKit
import WebKit

struct TVView: View {
    // Lista de videos/películas
    let movieClips = [
        "https://samplelib.com/lib/preview/mp4/sample-5s.mp4",
        "https://samplelib.com/lib/preview/mp4/sample-10s.mp4",
        "https://samplelib.com/lib/preview/mp4/sample-15s.mp4"
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    
                    // --- Carrusel de videos ---
                    Text("Movies & Videos")
                        .font(.title2.bold())
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(movieClips, id: \.self) { url in
                                VideoPlayer(player: AVPlayer(url: URL(string: url)!))
                                    .frame(width: 260, height: 160)
                                    .cornerRadius(12)
                                    .shadow(radius: 4)
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    Divider()
                        .padding(.horizontal)
                    
                    // --- Live TV usando tu script de Twitch ---
                    Text("Live TV")
                        .font(.title2.bold())
                        .padding(.horizontal)
                    
                    TwitchLiveScriptView()
                        .frame(height: 400) // Ajusta altura
                        .cornerRadius(12)
                        .shadow(radius: 4)
                        .padding(.horizontal)
                    
                    Spacer()
                }
                .padding(.top)
            }
            .navigationTitle("TV & Movies")
        }
    }
}

// MARK: - Twitch Live Player con tu script
struct TwitchLiveScriptView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.scrollView.isScrollEnabled = false
        webView.allowsBackForwardNavigationGestures = false
        
        // HTML con tu script de Twitch
        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        </head>
        <body style="margin:0; padding:0; background:black;">
        <div id="twitch-embed"></div>
        <script src="https://player.twitch.tv/js/embed/v1.js"></script>
        <script type="text/javascript">
          new Twitch.Player("twitch-embed", {
            channel: "tele_potencia_int"
          });
        </script>
        </body>
        </html>
        """
        
        webView.loadHTMLString(html, baseURL: nil)
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        // No hace falta actualizar dinámicamente
    }
}

#Preview {
    TVView()
}
