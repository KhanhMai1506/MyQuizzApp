//
//  QuizSetRow.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 8/7/25.
//

import SwiftUI

struct QuizSetRow: View {
    @Environment(\.colorScheme) var colorScheme
    let quizSet: QuizSet
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: "doc.richtext.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .foregroundStyle(.blue.gradient)
                .padding(10)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.blue.opacity(0.1))
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(quizSet.title)
                    .font(.system(.headline, design: .rounded))
                    .foregroundStyle(.primary)
                
                Text("📄 \(quizSet.questions.count) câu hỏi")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                
                if let path = quizSet.pdfFilePath?.lastPathComponent {
                    let fileName = URL(filePath: path).lastPathComponent
                    Text("\(fileName)")
                        .font(.footnote.monospaced())
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }
            }
            
            Spacer(minLength: 0)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(.secondarySystemBackground))
                .shadow(color: colorScheme == .dark ? .clear : .black.opacity(0.05), radius: 2, x: 0, y: 1)
        )
        .padding(.horizontal, 8)
    }
}

extension String {
    var lastPathComponent: String {
        return (self as NSString).lastPathComponent
    }
}

#Preview {
    QuizSetRow(quizSet: QuizSet.sample)
}
