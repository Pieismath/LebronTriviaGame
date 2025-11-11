//
//  GameView.swift
//  trvia game
//
//  Created by Jason Fang on 10/15/25.
//

import SwiftUI

struct GameView: View {
    @Environment(QuizViewModel.self) private var viewModel
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Score: \(viewModel.score)")
                    .font(.headline)
                Spacer()
                Text("⏱ \(viewModel.timeRemaining)s")
                    .font(.headline)
                    .foregroundStyle(viewModel.timeRemaining <= 3 ? .red : .primary)
            }
            .padding(.horizontal)
            
            Text(viewModel.currentQuestion.text)
                .font(.title2)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Image(systemName: viewModel.currentQuestion.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
            
            ForEach(Array(viewModel.currentQuestion.answers.enumerated()), id: \.0) { index, answer in
                Button(answer) {
                    viewModel.selectAnswer(index)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.showResult)
            }
            
            if viewModel.showResult {
                if let selected = viewModel.selectedIndex,
                   selected == viewModel.currentQuestion.correctIndex {
                    Text("✅ Correct!").foregroundStyle(.green)
                } else if viewModel.selectedIndex != nil {
                    Text("❌ Wrong! The correct answer was \(viewModel.currentQuestion.answers[viewModel.currentQuestion.correctIndex]).")
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                } else {
                    Text("⏰ Time's up! The correct answer was \(viewModel.currentQuestion.answers[viewModel.currentQuestion.correctIndex]).")
                        .foregroundStyle(.orange)
                        .multilineTextAlignment(.center)
                }
                Button("Next") {
                    viewModel.nextQuestion()
                }
                .padding(.top)
            }
            
            if viewModel.isGameOver {
                Text("Final Score: \(viewModel.score)")
                    .font(.title2)
                    .bold()

                Text("High Score: \(viewModel.highScore)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 10)

                Button("Restart") {
                    viewModel.restartGame()
                    path.removeLast(path.count)
                }
            }
        }
        .padding()
        .navigationTitle("LeBron Trivia")
        .onAppear {
            viewModel.startTimer()
        }
    }
}
