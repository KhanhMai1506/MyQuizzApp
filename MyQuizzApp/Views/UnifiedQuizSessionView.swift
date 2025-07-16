//
//  UnifiedQuizSessionView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 10/7/25.
//

import SwiftUI

struct UnifiedQuizSessionView: View {
    @State var viewModel: QuizSessionViewModel
    @State private var showScoreAlert = false
    @State private var showConfirmationAlert = false
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) var context
    
    @ViewBuilder
    private func answerOptionsView() -> some View {
        let answers = viewModel.currentQuestion.answers
        let selected = viewModel.selectedAnswers[viewModel.currentQuestion.id]
        let correctIndex = viewModel.currentQuestion.correctIndex
        let quizMode = viewModel.quizMode
        ForEach(Array(answers.indices), id: \.self) { index in
            let isSelected = selected == index
            let isCorrect = index == correctIndex
            let answerText = answers[index]
            let backgroundColor: Color = viewModel.background(for: index)
            let textColor: Color = viewModel.textColor(for: index)
            AnswerOptionView(
                index: index,
                answerText: answerText,
                isSelected: isSelected,
                isCorrect: isCorrect,
                quizMode: quizMode,
                action: {
                    viewModel.selectedAnswer(index: index)
                },
                backgroundColor: backgroundColor,
                textColor: textColor
            )
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Header đơn giản
                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.quizMode == .practice ? "🧠 Ôn tập" : "⏳ Kiểm tra")
                        .font(.title2).bold()
                    HStack {
                        Text("Câu \(viewModel.currentIndex + 1)/\(viewModel.questions.count)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Spacer()
                        if viewModel.quizMode == .test, viewModel.remainingTime != nil {
                            Text("⏰ \(viewModel.formattedTimeRemaining())")
                                .font(.subheadline.monospacedDigit())
                                .foregroundStyle(.blue)
                        }
                    }
                }
                .padding(.horizontal, 9)
                // Câu hỏi
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text(viewModel.currentQuestion.content)
                            .font(.title3)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        answerOptionsView()
                    }
                    Spacer()
                    // Nút điều hướng và điểm
                    if viewModel.isSubmitted {
                        // Không hiển thị điểm mặc định, chỉ alert
                    }
                    HStack(spacing: 12) {
                        if !viewModel.isFirstQuestion {
                            Button("⬅️ Trước") {
                                viewModel.isPreviousQuestion()
                            }
                        }
                        Spacer()
                        if !viewModel.isLastQuestion {
                            Button("Tiếp ➡️") {
                                viewModel.nextQuestion()
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        if !viewModel.isSubmitted && (viewModel.isLastQuestion || viewModel.quizMode == .test) {
                            Button("📝 Nộp bài") {
                                viewModel.submitQuiz()
                                saveQuizHistory()
                                showScoreAlert = true
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding()
                .navigationTitle("Làm bài")
                Button {
                    showConfirmationAlert.toggle()
                } label: {
                    Label("Kết thúc bài thi", systemImage: "arrow.uturn.backward")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.45))
                        .foregroundColor(.red)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom, 12)
            }
            .alert("🎉 Kết quả", isPresented: $showScoreAlert) {
                Button("Đóng", role: .cancel) { }
            } message: {
                let correct = viewModel.score()
                let total = viewModel.questions.count
                let wrong = total - correct
                Text("""
                ✅ Số câu đúng: \(correct)
                ❌ Số câu sai: \(wrong)
                ⭐️ Điểm: \(correct)/\(total)
                """)
            }
            .alert("⛔️ Bạn có chắc chắn muốn kết thúc bài làm?", isPresented: $showConfirmationAlert) {
                Button("Huỷ", role: .cancel) {}
                Button(viewModel.isSubmitted ? "Thoát" : "Nộp bài và thoát", role: .destructive) {
                    if !viewModel.isSubmitted {
                        viewModel.submitQuiz()
                        saveQuizHistory()
                    }
                    dismiss()
                }
            } message: {
                Text(
                    viewModel.isSubmitted
                    ? "Bạn sẽ thoát khỏi màn hình làm bài.\n📊 Kết quả đã được lưu trong mục **Lịch sử**."
                    : """
                        Nếu bạn thoát ngay lúc này, hệ thống sẽ **tự động nộp bài** và tính điểm hiện tại.
                        
                        ⛔️ Bạn sẽ **không thể chọn lại đáp án**.
                        
                        📊 Nếu muốn xem lại kết quả sau này, hãy vào tab **Lịch sử**.
                        """
                )
            }
        }
    }
    
    private func saveQuizHistory() {
        let answers: [AnswerResults] = viewModel.questions.compactMap { question -> AnswerResults? in
            guard let selected = viewModel.selectedAnswers[question.id] else { return nil }
            
            return AnswerResults(
                questionText: question.content,
                selectedAnswer: question.answers[selected],
                correctAnswer: question.answers[question.correctIndex],
                isCorrect: selected == question.correctIndex
            )
        }

        let history = QuizHistory(
            quizSetTitle: viewModel.quizSet.title,
            score: viewModel.score(),
            total: viewModel.questions.count,
            date: Date(),
            durationInSeconds: viewModel.totalDuration(), // = 0 nếu là practice
            mode: viewModel.quizMode,
            answers: answers
        )

        context.insert(history)
    }
}

#Preview {
    UnifiedQuizSessionView(viewModel: QuizSessionViewModel(quizSet: QuizSet.sample, quizMode: QuizMode.test, timeLimit: 1, shuffled: false))
}
