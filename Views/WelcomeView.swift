//
//  WelcomeView.swift
//  trvia game
//
//  Created by Jason Fang on 10/15/25.
//

import SwiftUI

struct WelcomeView: View {
    @Environment(QuizViewModel.self) private var viewModel
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 30) {
                Text("LeBron Trivia")
                    .font(.largeTitle).bold()
                Text("High Score: \(viewModel.highScore)")
                    .font(.title2)
                Button("Start Game") {
                    path.append("game")
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationDestination(for: String.self) { destination in
                if destination == "game" {
                    GameView(path: $path)
                }
            }
        }
    }
}
