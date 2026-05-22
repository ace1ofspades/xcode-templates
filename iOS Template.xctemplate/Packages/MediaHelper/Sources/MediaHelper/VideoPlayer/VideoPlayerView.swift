//
//  File 4.swift
//
//
//  Created by Yusuf Tekin on 15.03.2024.
//

import AVKit
import SwiftUI

public struct VideoButtonStyle: ButtonStyle {
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}

public struct VideoPlayerView<Content: View>: View {
    @State private var isPlaying = false

    let player: AVPlayer
    var icon: Content?

    public init(player: AVPlayer, icon: Content?) {
        self.player = player
        self.icon = icon
    }

    public init(player: AVPlayer) where Content == Image {
        self.init(player: player, icon: nil)
    }

    public var body: some View {
        VideoPlayer(player: player) {
            if !isPlaying {
                ZStack(alignment: .center) {
                    Button {
                        isPlaying.toggle()
                    } label: {
                        if let icon = icon {
                            icon
                        } else {
                            defaultPlayIcon
                        }
                    }
                }
            }
        }
        .onAppear {
            try? AVAudioSession.sharedInstance().setCategory(AVAudioSession.Category.playback, mode: AVAudioSession.Mode.default, options: [])
        }
        .onChange(of: isPlaying) { value in
            if value {
                if player.currentTime().seconds >= player.currentItem?.duration.seconds ?? 0 {
                    player.seek(to: .zero)
                }
                player.play()
            } else {
                player.pause()
            }
        }
        .onDisappear {
            player.pause()
            player.seek(to: .zero)
            isPlaying = false
        }
    }

    var defaultPlayIcon: some View {
        Image(systemName: "play.fill")
            .foregroundColor(.white)
            .font(.largeTitle)
            .padding()
            .background(Color.black.opacity(0.7))
            .clipShape(Circle())
            .padding()
    }

    private func timeString(time: CMTime) -> String {
        guard time.isValid else { return "00:00" }

        let totalSeconds = Int(time.seconds)
        let seconds = totalSeconds % 60
        let minutes = (totalSeconds / 60) % 60

        return String(format: "%02d:%02d", minutes, seconds)
    }
}

extension AVPlayerViewController {
    override open func viewDidLoad() {
        super.viewDidLoad()
        showsPlaybackControls = true
        allowsPictureInPicturePlayback = true
    }
}
