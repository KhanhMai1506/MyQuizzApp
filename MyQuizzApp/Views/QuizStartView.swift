//
//  QuizStartView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 9/7/25.
//

import SwiftUI

struct QuizStartView: View {
    @State var viewModel: QuizStartViewModel
    @State private var navigateToQuiz: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Card thông tin
                infoCard
                
                // Section chọn chế độ
                modeSection
                
                // Section chọn thời gian cho phần Test
                if viewModel.isTestMode {
                    timeLimitSection
                        .animation(.easeInOut, value: viewModel.selectedTimeLimit)
                    
                    Toggle(isOn: $viewModel.shuffeQuestion) {
                        HStack(spacing: 8) {
                            Image(systemName: "shuffle")
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Xáo trộn thứ tự câu hỏi")
                                Text("Trình tự câu hỏi sẽ được ngẫu nhiên mỗi lần thi.")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                }
                
                Spacer(minLength: 0)
                
                startButton
            }
            .navigationTitle("Chi tiết đề thi")
            .navigationDestination(isPresented: $navigateToQuiz, destination: {
                UnifiedQuizSessionView(
                    viewModel: {
                        let vm = QuizSessionViewModel(
                            quizSet: viewModel.quizSet,
                            quizMode: viewModel.selectedMode,
                            timeLimit: viewModel.selectedMode == .test ? viewModel.selectedTimeLimit : nil,
                            shuffled: viewModel.selectedMode == .test && viewModel.shuffeQuestion
                        )
                        DispatchQueue.main.async {
                            vm.startQuiz()
                        }
                        return vm
                    }()
                )
                .navigationBarBackButtonHidden(true)
            })
            .padding()
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .animation(.easeInOut, value: viewModel.selectedMode)
        }
        .onChange(of: viewModel.selectedMode) { _, newValue in
            if newValue != .test && viewModel.shuffeQuestion {
                viewModel.shuffeQuestion = false
            }
        }
    }
    
    var infoCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(viewModel.quizSet.title)
                .font(.title)
                .bold()
            
            HStack {
                Label("\(viewModel.quizSet.questions.count) câu hỏi", systemImage: "list.bullet.rectangle")
                
                Spacer(minLength: 0)
                
                Label(viewModel.fileName, systemImage: "doc.text")
            }
            .font(.callout)
            .foregroundStyle(.secondary)
            
            Label("Nhập ngày: \(viewModel.formattedDate)", systemImage: "calendar")
                .font(.callout)
                .foregroundStyle(.gray)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
                .shadow(color: .black.opacity(0.5), radius: 3, x: 0, y: 2)
        )
    }
    
    var modeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Chọn chế độ làm bài: ")
                .font(.headline)
            
            Picker("Chế độ", selection: $viewModel.selectedMode) {
                ForEach(QuizMode.allCases, id: \.self) { mode in
                    Text(mode.label)
                        .tag(mode)
                }
            }
            .pickerStyle(.segmented)
            
            Text(.init(viewModel.selectedMode.description))
                .font(.title3)
                .foregroundStyle(.secondary)
        }
    }
    
    var timeLimitSection: some View {
        HStack {
            Text("Chọn thời gian làm bài")
                .font(.headline)
            
            Spacer(minLength: 0)
            
            Picker("Thời gian", selection: $viewModel.selectedTimeLimit) {
                ForEach(viewModel.timeOptions, id: \.self) { time in
                    Text("\(time) phút")
                        .tag(time)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .pickerStyle(.menu)
        .tint(.red)
    }
    
    var startButton: some View {
        Button {
            navigateToQuiz.toggle()
        } label: {
            Text("Bắt đầu làm bài")
                .font(.title3)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .shadow(color: .blue.opacity(0.2), radius: 4, x: 0, y: 2)
        }
        .padding(.bottom, 16)
    }
}


#Preview {
    QuizStartView(viewModel: QuizStartViewModel(quizSet: QuizSet.sample))
}
