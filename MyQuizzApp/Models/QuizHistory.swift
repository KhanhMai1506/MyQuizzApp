//
//  QuizHistory.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 6/7/25.
//

import Foundation
import SwiftData

@Model
class QuizHistory: Identifiable, Hashable {
    @Attribute(.unique) var id: UUID
    var quizSetTitle: String        // Tên bộ đề
    var score: Int                  // Số điểm (Câu làm đúng)
    var total: Int                  // Tổng số câu hỏi của đề
    var date: Date                  // Thời gian bắt đầu làm đề
    var durationInSeconds: Int      // Tổng thời gian làm bài
    var mode: QuizMode              // Chế độ làm bài
    @Relationship(deleteRule: .cascade) var answers: [AnswerResults]    // Danh sách kết quả của từng câu trong bài
    var isFavorite: Bool            // Đánh dấu yêu thích
    //@Relationship var quizSet: QuizSet?     // Liên kết bộ đề
    //var note: String?               // Ghi chú (nếu có)
    
    init(id: UUID = UUID(), quizSetTitle: String, score: Int, total: Int, date: Date = Date(), durationInSeconds: Int, mode: QuizMode, answers: [AnswerResults] = [], isFavorite: Bool = false) {
        self.id = id
        self.quizSetTitle = quizSetTitle
        self.score = score
        self.total = total
        self.date = date
        self.durationInSeconds = durationInSeconds
        self.mode = mode
        self.answers = answers
        self.isFavorite = isFavorite
    }
}

extension QuizHistory {
    static var sampleQuizHistory: QuizHistory {
        QuizHistory(
            quizSetTitle: "Đề thi SwiftUI cơ bản",
            score: 9,
            total: 20,
            date: Date(),
            durationInSeconds: 300,
            mode: .test,
            answers: [
                AnswerResults(questionText: "SwiftUi là gì?", selectedAnswer: "Một framework UI của Apple", correctAnswer: "Một framework UI của Apple", isCorrect: true),
                AnswerResults(questionText: "State được khai báo bằng?", selectedAnswer: "@StateObject", correctAnswer: "@State", isCorrect: false),
            ],
            isFavorite: true
        )
    }
}
