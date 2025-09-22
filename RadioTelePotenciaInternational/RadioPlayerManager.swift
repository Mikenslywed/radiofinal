import Foundation
import AVFoundation
import Combine

class RadioPlayerManager: ObservableObject {
    static let shared = RadioPlayerManager()   // Instancia compartida (singleton)
    
    private var player: AVPlayer?
    @Published var isPlaying = false
    
    // 🔑 Importante: el init() ya NO es private
    init() {}
    
    func playStream(url: String) {
        guard let streamURL = URL(string: url) else { return }
        player = AVPlayer(url: streamURL)
        player?.play()
        isPlaying = true
    }
    
    func stop() {
        player?.pause()
        player = nil
        isPlaying = false
    }
}
