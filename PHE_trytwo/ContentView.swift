//
//  ContentView.swift
//  onebanc_PHE
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash = true

    var body: some View {
        NavigationStack{
            ZStack {
                if showSplash {
                    splashScreen(isActive: $showSplash, videoFileName: "Splash", videoFileExtension: "mp4")
                } else {
                    welcomeScreen()
                }
            }
        }
    }
}
#Preview {
    ContentView()
}
