//
//  StatisticsView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 12/7/25.
//

import SwiftUI
import Charts

struct StatisticsView: View {
    let history: QuizHistory
    
    var correct: Int {
        history.answers.filter({ $0.selectedAnswer == $0.correctAnswer }).count
    }
    
    var incorrect: Int {
        history.answers.count - correct
    }
    
    var total: Int {
        correct + incorrect
    }
    
    var stats: [AnswerStat] {
        [
            AnswerStat(label: "Số câu đúng", value: correct, color: .green),
            AnswerStat(label: "Số câu sai", value: incorrect, color: .red),
        ]
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                // Header
                VStack(spacing: 6) {
                    Text("Thống kê kết quả")
                        .font(.title.bold())
                    
                    Text("Tên bộ đề: ") + Text("\(history.quizSetTitle)")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
                
                // Pie Chart
                if total > 0 {
                    Chart(stats) { stat in
                        SectorMark(
                            angle: .value("Số lượng: ", stat.value),
                            innerRadius: .ratio(0.55),
                            angularInset: 1
                        )
                        .cornerRadius(6)
                        .foregroundStyle(stat.color.gradient)
                        .annotation(position: .overlay, alignment: .center) {
                            VStack(spacing: 2) {
                                Text(stat.label)
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.8))
                                Text("\(percentage(for: stat.value))%")
                                    .font(.caption.bold())
                                    .foregroundColor(.white)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .frame(height: 380)
                    .padding()
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .shadow(color: .black.opacity(0.25), radius: 6, y: 3)
                } else {
                    ContentUnavailableView(
                        "Không có dữ liệu",
                        systemImage: "chart.pie",
                        description: Text("Bài \(history.mode == .test ? "kiểm tra" : "luyện tập") này chưa có kết quả thống kê chi tiết ")
                    )
                    .padding(.top, 30)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Tổng kết")
                        .font(.headline)
                    
                    HStack(spacing: 16) {
                        Label("Số câu đúng: \(correct)", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                        
                        Spacer(minLength: 0)
                        
                        Label("Số câu sai: \(incorrect)", systemImage: "xmark.circle.fill")
                            .foregroundStyle(.red)
                    }
                    
                    if history.mode == .test {
                        Divider()
                        Label("Thời gian làm bài: \(formattedDuration(history.durationInSeconds))", systemImage: "clock")
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .shadow(color: .black.opacity(0.25), radius: 2, y: 1)
                
                //Spacer(minLength: 20)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
    
    func formattedDuration(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let sec = seconds % 60
        return String(format: "%02d:%02d", minutes, sec)
    }
    
    func percentage(for value: Int) -> Int {
        guard total > 0 else { return 0 }
        return Int((Double(value) / Double(total)) * 100)
    }
}

#Preview {
    StatisticsView(history: QuizHistory.sampleQuizHistory)
}
