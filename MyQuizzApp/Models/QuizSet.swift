//
//  QuizSet.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 6/7/25.
//

import Foundation
import SwiftData

@Model
class QuizSet: Identifiable, Hashable {
    @Attribute(.unique) var id: UUID
    var title: String
    var createAt: Date
    var pdfFilePath: String?
    @Relationship(deleteRule: .cascade) var questions: [Question]
    
    init(id: UUID = UUID(), title: String, createAt: Date = Date(), pdfFilePath: String? = nil, questions: [Question] = []) {
        self.id = id
        self.title = title
        self.createAt = createAt
        self.pdfFilePath = pdfFilePath
        self.questions = questions
    }
}

extension QuizSet {
    static let sample: QuizSet = {
        QuizSet(title: "Hệ phân tán - CS420",
                pdfFilePath: "/Users/mai/Documents/he-phan-tan.pdf",
                questions: Question.sampleQuestions)
    }()
    
    static let sampleList: [QuizSet] = [
        QuizSet(
            title: "Mạng máy tính - CS252",
            pdfFilePath: "/files/mang.pdf",
            questions: Question.sampleQuestions
        ),
        QuizSet(
            title: "Hệ điều hành - CR250",
            pdfFilePath: "/files/hdh.pdf",
            questions: Question.sampleQuestions
        ),
        QuizSet(
            title: "CTDL & Giải thuật - CS316",
            pdfFilePath: "/files/ctdl.pdf",
            questions: Question.sampleQuestions
        )
    ]
}
