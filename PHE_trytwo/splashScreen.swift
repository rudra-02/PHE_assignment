//
//  splashScreen.swift
//  onebanc_PHE
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI
import AVKit

struct splashScreen: View {
    @State private var showFullScreenVideo = true
    @Binding var isActive: Bool
    let player: AVPlayer

    init(isActive: Binding<Bool>, videoFileName: String, videoFileExtension: String) {
        _isActive = isActive
        
        if let url = Bundle.main.url(forResource: "Splash", withExtension: "mp4") {
            player = AVPlayer(url: url)
        }
        else {
            fatalError("Video file not found")
        }

    }

    var body: some View {
        VideoPlayer(player: player)

            .onAppear {
                player.play()
                NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: player.currentItem, queue: .main) { _ in
                    withAnimation {
                        self.isActive = false
                    }
                }
            }
            .scaledToFill()
            .frame(
               width:UIScreen.main.bounds.width + 800,
               height:UIScreen.main.bounds.height + 100
            )
            .clipped()
            .edgesIgnoringSafeArea(.all)
            .onDisappear {
                player.pause()
                player.seek(to: .zero)
            }
    }
}


