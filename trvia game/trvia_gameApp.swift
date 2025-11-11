//
//  trvia_gameApp.swift
//  trvia game
//
//  Created by Jason Fang on 10/15/25.
//

import SwiftUI

@main
struct trvia_gameApp: App {
    @State private var viewModel = QuizViewModel()

    var body: some Scene {
        WindowGroup {
            WelcomeView()
                .environment(viewModel)
        }
    }
}
