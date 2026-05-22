//
//  File.swift
//
//
//  Created by Yusuf Tekin on 23.08.2024.
//

import AVKit
import SwiftUI

public struct SocialVideoPlayer<Content: View>: View {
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
        GeometryReader { geometry in
            VideoPlayer(player: player)
                .onTapGesture {
                    isPlaying.toggle()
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
                .onChange(of: geometry.frame(in: .global)) { globalFrame in
                    let screenHeight = UIScreen.main.bounds.height
                    let screenWidth = UIScreen.main.bounds.width

                    if (globalFrame.minY < 0 || globalFrame.minY > screenHeight * 0.6) ||
                        (globalFrame.minX < 0 || globalFrame.maxX > screenWidth) {
                        isPlaying = false
                    } else {
                        isPlaying = true
                    }
                }
                .onDisappear {
                    player.pause()
                    player.seek(to: .zero)
                    isPlaying = false
                }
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
