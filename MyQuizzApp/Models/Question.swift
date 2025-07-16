//
//  Question.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 6/7/25.
//

import Foundation
import SwiftData

@Model
class Question {
    @Attribute(.unique) var id: UUID
    var content: String         // Nội dung câu hỏi
    var answers: [String] = []       // Danh sách các đáp án: [A, B, C, D]
    var correctIndex: Int       // Vị trí đáp án đúng trong mảng answer
    
    init(id: UUID = UUID(), content: String, answers: [String], correctIndex: Int) {
        self.id = id
        self.content = content
        self.answers = answers
        self.correctIndex = correctIndex
    }
}

extension Question {
    static let sampleQuestions: [Question] = [
        Question(content: "Lớp ứng dụng trong mô hình OSI là lớp thứ mấy?",
                 answers: ["3", "5", "6", "7"],
                 correctIndex: 3,),
        Question(
            content: "TCP hoạt động theo cơ chế nào?",
            answers: ["Kết nối", "Không kết nối kkkkkanakakkakanskskskkskskskskssss", "Không đồng bộ ándlnanflanslkdnlkansdasd", "Định tuyến ádasdasdasdasdasdasdasdasdasd"],
            correctIndex: 0,
        ),
        Question(
            content: "Cổng mặc định của HTTP là bao nhiêu?",
            answers: ["443", "80", "21", "22"],
            correctIndex: 1,
        )
    ]
}
