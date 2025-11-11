//
//  QuizViewModel 2.swift
//  trvia game
//
//  Created by Jason Fang on 10/15/25.
//


import SwiftUI
import Combine

@Observable
class QuizViewModel {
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
    
    // MARK: - Game State
    var currentIndex = 0
    var score = 0
    var highScore = 0
    var showResult = false
    var isGameOver = false
    var selectedIndex: Int? = nil
    
    // MARK: - Timer
    var timeRemaining = 10
    private var timer: AnyCancellable?
    
    var currentQuestion: Question {
        questions[currentIndex]
    }
    
    // MARK: - Game Logic
    func startTimer() {
        timer?.cancel()
        timeRemaining = 10
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.timeUp()
                }
            }
    }
    
    func timeUp() {
        timer?.cancel()
        showResult = true
        // Don’t award points if unanswered
    }
    
    func selectAnswer(_ index: Int) {
        guard !showResult else { return }
        selectedIndex = index
        showResult = true
        timer?.cancel()
        if index == currentQuestion.correctIndex {
            score += 1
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
        timer?.cancel()
        if score > highScore {
            highScore = score
        }
    }
    
    func restartGame() {
        score = 0
        currentIndex = 0
        showResult = false
        isGameOver = false
        selectedIndex = nil
        startTimer()
    }
}