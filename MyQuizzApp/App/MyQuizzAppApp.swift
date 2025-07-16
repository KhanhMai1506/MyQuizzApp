//
//  MyQuizzAppApp.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 6/7/25.
//

import SwiftUI
import SwiftData

@main
struct MyQuizzAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Question.self, QuizSet.self, QuizHistory.self])
    }
}
