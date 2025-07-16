//
//  PDFParse.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 8/7/25.
//

import Foundation

struct PDFParse {
    static func parse(text: String) -> [Question] {
        var questions: [Question] = []
        let lines = text.components(separatedBy: .newlines)
        
        var content = ""
        var answers: [String] = []
        var correctIndex: Int?
        let questionRegex = try! NSRegularExpression(pattern: "^Câu\\s+\\d+([:.])?\\s?", options: [])
        
        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.isEmpty { continue } // Bỏ qua dòng trống
            
            // Nhận diện câu hỏi bằng regex
            if questionRegex.firstMatch(in: trimmed, options: [], range: NSRange(location: 0, length: trimmed.utf16.count)) != nil {
                if answers.count == 4, let correct = correctIndex {
                    questions.append(Question(content: content, answers: answers, correctIndex: correct))
                }
                content = trimmed
                answers = []
                correctIndex = nil
            } else if trimmed.hasPrefix("A.") || trimmed.hasPrefix("*A.") {
                (correctIndex, answers) = parseAnswer(trimmed, index: 0, answers, correctIndex)
            } else if trimmed.hasPrefix("B.") || trimmed.hasPrefix("*B.") {
                (correctIndex, answers) = parseAnswer(trimmed, index: 1, answers, correctIndex)
            } else if trimmed.hasPrefix("C.") || trimmed.hasPrefix("*C.") {
                (correctIndex, answers) = parseAnswer(trimmed, index: 2, answers, correctIndex)
            } else if trimmed.hasPrefix("D.") || trimmed.hasPrefix("*D.") {
                (correctIndex, answers) = parseAnswer(trimmed, index: 3, answers, correctIndex)
            }
        }
        // Câu cuối
        if answers.count == 4, let correct = correctIndex {
            questions.append(Question(content: content, answers: answers, correctIndex: correct))
        }
        return questions
    }
    
    private static func parseAnswer(_ line: String, index: Int, _ answers: [String], _ correctIndex: Int?) -> (Int?, [String]) {
        var newAnswers = answers
        var correct = correctIndex
        let clean = line.replacingOccurrences(of: "*", with: "").dropFirst(2).trimmingCharacters(in: .whitespaces)
        newAnswers.append(String(clean))
        if line.hasPrefix("*") { correct = index }
        return (correct, newAnswers)
    }
}



