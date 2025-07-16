//
//  AnswerResults.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 11/7/25.
//

import Foundation
import SwiftData

@Model
class AnswerResults {
    @Attribute(.unique) var id: UUID
    var questionText: String        // Nội dung của câu hỏi
    var selectedAnswer: String      // Đáp án được lựa chọn
    var correctAnswer: String       // Đáp án đúng câu hỏi
    var isCorrect: Bool             // Đúng hay sai
    
    init(id: UUID = UUID(), questionText: String, selectedAnswer: String, correctAnswer: String, isCorrect: Bool) {
        self.id = id
        self.questionText = questionText
        self.selectedAnswer = selectedAnswer
        self.correctAnswer = correctAnswer
        self.isCorrect = selectedAnswer == correctAnswer
    }
}
