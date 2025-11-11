import SwiftUI
import WebKit
import AVKit

struct TVView: View {
    @State private var isLandscape = UIDevice.current.orientation.isLandscape
    @State private var selectedVideoURL: URL? = nil

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            GeometryReader { geo in
                if isLandscape {
                    // --- Landscape: Twitch fullscreen ---
                    TwitchFullScreenView()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .ignoresSafeArea()
                } else {
                    // --- Portrait: Twitch + Offline videos ---
                    VStack(spacing: 0) {
                        TwitchFullScreenView()
                            .frame(width: geo.size.width, height: geo.size.width * 9/16)
                            .clipped()
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("📼 Videos Offline")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                                .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    OfflineVideoCard(
                                        title: "Julius Caesar",
                                        thumbnail: "https://ia601600.us.archive.org/29/items/christian-movies/Julius%20Caesar.thumbs/Julius%20Caesar_000001.jpg",
                                        url: "https://archive.org/download/christian-movies/Julius%20Caesar.mp4",
                                        selectedVideoURL: $selectedVideoURL
                                    )
                                    OfflineVideoCard(
                                        title: "God's Outlaw",
                                        thumbnail: "https://ia601600.us.archive.org/29/items/christian-movies/God%20s%20Outlaw.thumbs/God%20s%20Outlaw_000001.jpg",
                                        url: "https://archive.org/download/christian-movies/God%20s%20Outlaw.mp4",
                                        selectedVideoURL: $selectedVideoURL
                                    )
                                    OfflineVideoCard(
                                        title: "Jacob",
                                        thumbnail: "https://ia601600.us.archive.org/29/items/christian-movies/Jacob.thumbs/Jacob_000001.jpg",
                                        url: "https://archive.org/download/christian-movies/Jacob.mp4",
                                        selectedVideoURL: $selectedVideoURL
                                    )
                                    OfflineVideoCard(
                                        title: "Martin Luther",
                                        thumbnail: "https://ia601600.us.archive.org/29/items/christian-movies/Martin%20Luther.thumbs/Martin%20Luther_000001.jpg",
                                        url: "https://archive.org/download/christian-movies/Martin%20Luther.mp4",
                                        selectedVideoURL: $selectedVideoURL
                                    )
                                }
                                .padding(.horizontal)
                            }
                            .padding(.bottom, 10)
                        }
                        .frame(maxWidth: .infinity)
                        .background(Color.black)
                    }
                }
            }
        }
        // Detectar rotación
        .onRotate { newOrientation in
            isLandscape = newOrientation.isLandscape
        }
        .fullScreenCover(item: $selectedVideoURL) { url in
            VideoPlayerView(url: url)
        }
    }
}

// MARK: - Twitch Player
struct TwitchFullScreenView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.isOpaque = false
        webView.backgroundColor = .black

        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            html, body {
                margin: 0;
                padding: 0;
                background-color: black;
                height: 100%;
                width: 100%;
                overflow: hidden;
            }
            #twitch-embed {
                position: fixed;
                top: 0;
                left: 0;
                width: 100vw;
                height: 100vh;
            }
        </style>
        </head>
        <body>
            <div id="twitch-embed"></div>
            <script src="https://player.twitch.tv/js/embed/v1.js"></script>
            <script type="text/javascript">
                new Twitch.Player("twitch-embed", {
                    channel: "tele_potencia_int",
                    autoplay: true,
                    muted: false,
                    width: "100%",
                    height: "100%",
                    parent: ["radio-potenciainternational-app.com"]
                });
            </script>
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: URL(string: "https://radio-potenciainternational-app.com"))
        return webView
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

// MARK: - Offline Video Card
struct OfflineVideoCard: View {
    let title: String
    let thumbnail: String
    let url: String
    @Binding var selectedVideoURL: URL?

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            AsyncImage(url: URL(string: thumbnail)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 240, height: 140)
            .cornerRadius(12)
            .shadow(radius: 5)

            Text(title)
                .foregroundColor(.white)
                .font(.headline)
                .lineLimit(1)
        }
        .onTapGesture {
            if let videoURL = URL(string: url) {
                selectedVideoURL = videoURL
            }
        }
    }
}

// MARK: - In-App Video Player
struct VideoPlayerView: View {
    let url: URL
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VideoPlayer(player: AVPlayer(url: url))
                .ignoresSafeArea()
        }
        .onTapGesture {
            dismiss()
        }
    }
}

// MARK: - Detect Rotation
struct DeviceRotationViewModifier: ViewModifier {
    let action: (UIDeviceOrientation) -> Void

    func body(content: Content) -> some View {
        content
            .onAppear()
            .onReceive(NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)) { _ in
                action(UIDevice.current.orientation)
            }
    }
}

extension View {
    func onRotate(perform action: @escaping (UIDeviceOrientation) -> Void) -> some View {
        self.modifier(DeviceRotationViewModifier(action: action))
    }
}

extension URL: @retroactive Identifiable {
    public var id: String { absoluteString }
}

#Preview {
    TVView()
}

