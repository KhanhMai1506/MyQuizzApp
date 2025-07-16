//
//  QuizSessionViewModel.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 10/7/25.
//

import Foundation
import Observation
import SwiftUICore

@Observable
class QuizSessionViewModel {
    let quizSet: QuizSet
    let quizMode: QuizMode
    let timeLimit: Int?   // Chỉ áp dụng cho chế độ test, tính bằng phút
    
    private(set) var questions: [Question] = []
    private(set) var currentIndex: Int = 0
    var selectedAnswers: [UUID: Int] = [:]  // [QuestionID : AnswerIndex]
    
    var isSubmitted: Bool = false
    var startTime: Date = Date()
    var endTime: Date?
    
    // MARK: Timer
    var remainingTime: Int? = nil // giây
    var timer: Timer?
    
    init(quizSet: QuizSet, quizMode: QuizMode, timeLimit: Int? = nil, shuffled: Bool) {
        print("[DEBUG] Khởi tạo QuizSessionViewModel - quizMode: \(quizMode), shuffled: \(shuffled)")
        self.quizSet = quizSet
        self.quizMode = quizMode
        self.timeLimit = timeLimit
        self.questions = shuffled ? quizSet.questions.shuffled() : quizSet.questions
        self.startTime = Date()
        
        if quizMode == .test, let timeLimit = timeLimit {
            self.remainingTime = timeLimit * 60
        }
        print("[DEBUG] Thứ tự câu hỏi sau khi khởi tạo:")
        for (i, q) in self.questions.enumerated() {
            print("\(i+1). \(q.content)")
        }
    }
    
    // Hàm này sẽ được gọi khi thực sự bắt đầu làm bài
    func startQuiz() {
        if quizMode == .test, let timeLimit = timeLimit {
            self.remainingTime = timeLimit * 60
            self.startTime = Date()
            startTimer()
        }
    }
    
    // MARK: Timer Logic
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self, let time = self.remainingTime else { return }

            if time > 0 {
                self.remainingTime = time - 1
            } else {
                if self.isLastQuestion {
                    self.submitQuiz()
                } else {
                    self.currentIndex += 1
                    self.remainingTime = self.timeLimit! * 60  // reset thời gian cho câu mới
                }
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func totalDuration() -> Int {
        guard let end = endTime, quizMode == .test else { return 0 }
        return Int(end.timeIntervalSince(startTime))
    }
    
    deinit {
        stopTimer()
    }
    
    // MARK: - Navigation
    var currentQuestion: Question {
        questions[currentIndex]
    }
    
    var isLastQuestion: Bool {
        currentIndex == questions.count - 1
    }
    
    var isFirstQuestion: Bool {
        currentIndex == 0
    }
    
    func selectedAnswer(index: Int) {
        // Nếu đã nộp bài thì không cho chọn lại đáp án
        guard !isSubmitted else { return }
        selectedAnswers[currentQuestion.id] = index
    }
    
    func nextQuestion() {
        if currentIndex < questions.count - 1 {
            currentIndex += 1
        }
    }
    
    func isPreviousQuestion() {
        if currentIndex > 0 {
            currentIndex -= 1
        }
    }
    
    func submitQuiz() {
        guard !isSubmitted else { return }
        isSubmitted = true
        stopTimer()
        
        if quizMode == .test {
            endTime = Date()
        }
    }
    
    func score() -> Int {
        selectedAnswers.reduce(0) { total, item in
            let (id, selectedIndex) = item
            if let question = questions.first(where: { $0.id == id }),
               selectedIndex == question.correctIndex {
                return total + 1
            } else {
                return total
            }
        }
    }
    
    func isCorrectAnswer(for index: Int) -> Bool {
        return index == currentQuestion.correctIndex
    }
    
    func textColor(for index: Int) -> Color {
        // Nếu chưa chọn gì → màu mặc định
        guard let selected = selectedAnswers[currentQuestion.id] else {
            return .primary
        }

        // Nếu đang ở chế độ TEST và chưa nộp → không đổi màu
        if quizMode == .test && !isSubmitted {
            return .primary
        }

        // Nếu đã chọn và đã nộp → đánh màu đúng/sai
        if selected == index {
            return isCorrectAnswer(for: index) ? .green : .red
        } else if index == currentQuestion.correctIndex {
            return .green.opacity(0.7)
        }

        return .secondary
    }
    
    func background(for index: Int) -> Color {
        guard let selected = selectedAnswers[currentQuestion.id] else {
            return Color(.secondarySystemBackground)
        }

        // Chế độ TEST - chưa nộp → chỉ tô nền đáp án được chọn
        if quizMode == .test && !isSubmitted {
            return selected == index ? .blue.opacity(0.2) : Color(.secondarySystemBackground)
        }

        // Sau khi nộp bài hoặc chế độ ôn tập
        if selected == index {
            return isCorrectAnswer(for: index) ? .green.opacity(0.2) : .red.opacity(0.2)
        } else if index == currentQuestion.correctIndex {
            return .green.opacity(0.1)
        }

        return selected == index ? .blue.opacity(0.2) : Color(.secondarySystemBackground)
    }
    
    func formattedTimeRemaining() -> String {
        guard let time = remainingTime else { return "--:--" }
        let minutes = time / 60
        let seconds = time % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
