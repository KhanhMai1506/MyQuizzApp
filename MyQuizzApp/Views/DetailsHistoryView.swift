import SwiftUI

struct DetailsHistoryView: View {
    let history: QuizHistory
    
    var body: some View {
        VStack(spacing: 0) {
            // Header cố định
            VStack(spacing: 12) {
                Text(history.quizSetTitle)
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.primary)

                HStack(spacing: 16) {
                    Label(history.mode == .test ? "Kiểm tra" : "Ôn tập",
                          systemImage: history.mode == .test ? "checklist.checked" : "book.fill")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Label("\(history.score)/\(history.total)", systemImage: "star.fill")
                        .font(.subheadline.bold())
                        .foregroundStyle(.yellow)

                    if history.mode == .test {
                        Label(formattedDuration(history.durationInSeconds), systemImage: "clock")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.systemGroupedBackground))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)

            // Scroll content
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    ForEach(history.answers.indices, id: \.self) { index in
                        let answer = history.answers[index]
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text("Câu \(index + 1)")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                Spacer()
                                Image(systemName: answer.selectedAnswer == answer.correctAnswer ? "checkmark.seal.fill" : "xmark.seal.fill")
                                    .foregroundStyle(answer.selectedAnswer == answer.correctAnswer ? .green : .red)
                            }

                            Text(answer.questionText)
                                .font(.body.bold())
                                .foregroundStyle(.primary)

                            VStack(alignment: .leading, spacing: 6) {
                                Label("Đáp án đúng: \(answer.correctAnswer)", systemImage: "checkmark.circle")
                                    .font(.subheadline)
                                    .foregroundStyle(.green)

                                if answer.selectedAnswer == answer.correctAnswer {
                                    Label("Bạn chọn đúng", systemImage: "hand.thumbsup.fill")
                                        .foregroundStyle(.green)
                                        .font(.subheadline.bold())
                                } else {
                                    Label("Bạn đã chọn: \(answer.selectedAnswer)", systemImage: "hand.thumbsdown.fill")
                                        .foregroundStyle(.red)
                                        .font(.subheadline.bold())
                                }
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(answer.selectedAnswer == answer.correctAnswer ? Color.green.opacity(0.15) : Color.red.opacity(0.15))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .strokeBorder(Color.primary.opacity(0.05))
                        )
                    }
                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("📝 Chi tiết kết quả")
        .navigationBarTitleDisplayMode(.inline)
    }

    func formattedDuration(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let sec = seconds % 60
        return String(format: "%02d:%02d", minutes, sec)
    }
}

#Preview {
    NavigationStack {
        DetailsHistoryView(history: QuizHistory.sampleQuizHistory)
    }
}
