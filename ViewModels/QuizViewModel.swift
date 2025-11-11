//
//  QuizViewModel.swift
//  trvia game
//
//  Created by Jason Fang on 10/15/25.
//

import SwiftUI
import AVFoundation

@Observable
class QuizViewModel {
    private var player: AVAudioPlayer?

    private func playSound(named filename: String, ext: String = "mp3") {
        guard let url = Bundle.main.url(forResource: filename, withExtension: ext) else {
            print("⚠️ Missing sound file: \(filename).\(ext)")
            return
        }
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()
            player?.play()
        } catch {
            print("⚠️ Failed to play \(filename): \(error)")
        }
    }

    private(set) var questions: [Question] = [
        Question(
            text: "In Game 6 of the 2012 Eastern Conference Finals vs. Boston, how many points did LeBron James score?",
            imageName: "flame",
            answers: ["35", "40", "45", "51"],
            correctIndex: 2
        ),
        Question(
            text: "Which head coach gave LeBron the nickname 'The Chosen One' during his high school days?",
            imageName: "person.text.rectangle",
            answers: ["Dru Joyce II", "Keith Dambrot", "Mike Krzyzewski", "Paul Silas"],
            correctIndex: 1
        ),
        Question(
            text: "LeBron recorded his first NBA triple-double against which team?",
            imageName: "basketball",
            answers: ["Denver Nuggets", "Portland Trail Blazers", "Milwaukee Bucks", "Toronto Raptors"],
            correctIndex: 0
        ),
        Question(
            text: "What shoe model did LeBron debut during the 2016 Finals 'Block' game?",
            imageName: "shoeprints.fill",
            answers: ["LeBron 12 Elite", "LeBron 13 Elite", "LeBron Soldier 10", "LeBron 14"],
            correctIndex: 2
        ),
        Question(
            text: "Which player assisted LeBron on the iconic alley-oop in Game 4 of the 2012 Eastern Conference Finals vs. Indiana?",
            imageName: "arrow.up.right.circle",
            answers: ["Dwyane Wade", "Mario Chalmers", "Chris Bosh", "Norris Cole"],
            correctIndex: 0
        )
    ]

    var currentIndex = 0
    var score = 0
    var highScore = 0
    var showResult = false
    var isGameOver = false
    var selectedIndex: Int? = nil
    var timeRemaining = 10
    private var timer: Timer?

    var currentQuestion: Question {
        questions[currentIndex]
    }

    func startTimer() {
        timer?.invalidate()
        timeRemaining = 10
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.timeUp()
            }
        }
    }

    func timeUp() {
        timer?.invalidate()
        showResult = true
        playSound(named: "buzzer2-6109")
    }

    func selectAnswer(_ index: Int) {
        guard !showResult else { return }
        selectedIndex = index
        showResult = true
        timer?.invalidate()

        if index == currentQuestion.correctIndex {
            score += 1
            playSound(named: "the-correct-answer-33-183620")
        } else {
            playSound(named: "buzzer-or-wrong-answer-20582")
        }
    }

    func nextQuestion() {
        showResult = false
        selectedIndex = nil
        if currentIndex < questions.count - 1 {
            currentIndex += 1
            startTimer()
        } else {
            endGame()
        }
    }

    func endGame() {
        isGameOver = true
        timer?.invalidate()
        if score > highScore {
            highScore = score
        }
    }

    func restartGame() {
        timer?.invalidate()
        score = 0
        currentIndex = 0
        showResult = false
        isGameOver = false
        selectedIndex = nil
        startTimer()
    }
}
