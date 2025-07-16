//
//  QuizStartViewModel.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 9/7/25.
//

import Foundation
import Observation

@Observable
class QuizStartViewModel {
    let quizSet: QuizSet
    var selectedMode: QuizMode = .practice
    var selectedTimeLimit = 5  // phút
    let timeOptions = [1, 5, 10, 15, 20, 25, 30]
    var shuffeQuestion: Bool = false
    
    init(quizSet: QuizSet) {
        self.quizSet = quizSet
    }
    
    var isTestMode: Bool {
        selectedMode == .test
    }
    
    var fileName: String {
        quizSet.pdfFilePath?.lastPathComponent ?? "Không có"
    }
    
    var formattedDate: String {
        quizSet.createAt.formatted(date: .long, time: .shortened)
    }
}
