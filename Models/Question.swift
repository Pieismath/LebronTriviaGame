//
//  Question.swift
//  trvia game
//
//  Created by Jason Fang on 10/15/25.
//

import Foundation

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let imageName: String
    let answers: [String]
    let correctIndex: Int
}
