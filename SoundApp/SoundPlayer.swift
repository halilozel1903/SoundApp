import AVFoundation
import Observation

/// Plays one sound file of the app with `AVAudioPlayer`.
@MainActor
@Observable
final class SoundPlayer {
    private(set) var isPlaying = false
    private(set) var time: TimeInterval = 0
    /// What went wrong, for the user.
    private(set) var error: String?

    var volume: Float = 0.5 {
        didSet { player?.volume = volume }
    }

    var duration: TimeInterval { player?.duration ?? 0 }

    @ObservationIgnored private var player: AVAudioPlayer?

    init(file: String, type: String) {
        guard let url = Bundle.main.url(forResource: file, withExtension: type) else {
            error = "\(file).\(type) is not in the app."
            return
        }
        do {
            // Playback also sounds while the phone is on silent.
            try AVAudioSession.sharedInstance().setCategory(.playback)
            let player = try AVAudioPlayer(contentsOf: url)
            player.volume = volume
            player.numberOfLoops = -1
            player.prepareToPlay()
            self.player = player
        } catch {
            self.error = error.localizedDescription
        }
    }

    func play() {
        isPlaying = player?.play() ?? false
    }

    func pause() {
        player?.pause()
        isPlaying = false
    }

    /// Stops and goes back to the start. `stop()` alone keeps the position.
    func reset() {
        player?.stop()
        player?.currentTime = 0
        time = 0
        isPlaying = false
    }

    func seek(to time: TimeInterval) {
        player?.currentTime = time
        self.time = time
    }

    /// Follows the position while the sound plays. A phone call can pause the player, so it also checks that.
    func follow() async {
        while !Task.isCancelled {
            if let player, isPlaying {
                time = player.currentTime
                isPlaying = player.isPlaying
            }
            try? await Task.sleep(for: .milliseconds(200))
        }
    }
}
