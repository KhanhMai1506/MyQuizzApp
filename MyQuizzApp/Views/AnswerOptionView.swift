//
//  AnswerOptionView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 10/7/25.
//

import SwiftUI

struct AnswerOptionView: View {
    let index: Int
    let answerText: String
    let isSelected: Bool
    let isCorrect: Bool
    let quizMode: QuizMode
    let action: () -> Void
    let backgroundColor: Color
    let textColor: Color
    
    var body: some View {
        Button(action: action) {
            HStack(alignment: .top) {
                Text("\(["A", "B", "C", "D"][index]). \(answerText)")
                    .multilineTextAlignment(.leading)
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
                    .foregroundStyle(textColor)
                
                Spacer(minLength: 0)
                
                if quizMode == .practice && isSelected {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundStyle(isCorrect ? .green : .red)
                }
            }
            .padding()
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    AnswerOptionView(index: 1, answerText: "123", isSelected: true, isCorrect: true, quizMode: QuizMode.test, action: {}, backgroundColor: .red, textColor: .red)
}
