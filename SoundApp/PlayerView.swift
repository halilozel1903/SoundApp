import SwiftUI

struct PlayerView: View {
    @State private var player = SoundPlayer(file: "loop", type: "m4a")

    var body: some View {
        VStack(spacing: 32) {
            Text("Sound App").font(.largeTitle.bold())
            Image(systemName: "waveform")
                .font(.system(size: 120))
                .foregroundStyle(.tint)
                .symbolEffect(.variableColor.iterative, isActive: player.isPlaying)
                .accessibilityHidden(true)

            if let error = player.error {
                Text(error).foregroundStyle(.red)
            }

            VStack {
                Slider(
                    value: Binding { player.time } set: { player.seek(to: $0) },
                    in: 0...max(player.duration, 1)
                )
                .accessibilityLabel("Position")
                HStack {
                    Text(format(player.time))
                    Spacer()
                    Text(format(player.duration))
                }
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
            }

            HStack(spacing: 24) {
                Button("Reset", systemImage: "backward.end.fill", action: player.reset)
                if player.isPlaying {
                    Button("Pause", systemImage: "pause.fill", action: player.pause)
                        .buttonStyle(.borderedProminent)
                } else {
                    Button("Play", systemImage: "play.fill", action: player.play)
                        .buttonStyle(.borderedProminent)
                }
            }
            .buttonStyle(.bordered)
            .controlSize(.large)

            HStack {
                Image(systemName: "speaker.fill").accessibilityHidden(true)
                Slider(value: $player.volume, in: 0...1).accessibilityLabel("Volume")
                Image(systemName: "speaker.wave.3.fill").accessibilityHidden(true)
            }
            .foregroundStyle(.secondary)
        }
        .padding(24)
        .task { await player.follow() }
    }

    private func format(_ time: TimeInterval) -> String {
        Duration.seconds(time).formatted(.time(pattern: .minuteSecond))
    }
}

#Preview {
    PlayerView()
}
