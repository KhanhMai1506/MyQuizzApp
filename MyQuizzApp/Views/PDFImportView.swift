//
//  PDFImportView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 8/7/25.
//

import SwiftUI
import SwiftData

struct PDFImportView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \QuizSet.title) private var quizSets: [QuizSet]
    
    @State private var viewModel: PDFImportViewModel
    @State private var isImporting: Bool = false
    @State private var selectedQuizSet: QuizSet? = nil
    
    init(context: ModelContext) {
        _viewModel = State(wrappedValue: .init(context: context))
    }
    
    @State private var searchText: String = ""
    var filteredQuizSets: [QuizSet] {
        if searchText.isEmpty {
            return quizSets
        } else {
            return quizSets.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if filteredQuizSets.isEmpty {
                    // Giao diện khi chưa import đề
                    ContentUnavailableView {
                        Label("Chưa có bộ đề nào được chọn", systemImage: "doc.text.magnifyingglass")
                    } description: {
                        Text("Hãy import file PDF đề thi để bắt đầu.")
                    } actions: {
                        Button {
                            isImporting.toggle()
                        } label: {
                            Label("Import đề thi (PDF)", systemImage: "plus")
                                .font(.headline)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.mini)
                    }
                    .padding()
                } else {
                    // Giao diện danh sách bộ đề
                    List {
                        ForEach(filteredQuizSets) { quizSet in
                            QuizSetRow(quizSet: quizSet)
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    selectedQuizSet = quizSet
                                }
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        withAnimation {
                                            context.delete(quizSet)
                                        }
                                    } label: {
                                        Label("Xoá", systemImage: "trash")
                                    }
                                }
                                .listRowInsets(EdgeInsets(top: 8, leading: 4, bottom: 4, trailing: 8))
                        }
                        .listRowSeparator(.hidden)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("📚 Bộ đề trắc nghiệm")
            .navigationDestination(item: $selectedQuizSet) { quizSet in
                QuizStartView(viewModel: QuizStartViewModel(quizSet: quizSet))
            }
            .searchable(text: $searchText, prompt: "Tìm bộ đề...")
            .toolbar {
                if !filteredQuizSets.isEmpty {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            isImporting.toggle()
                        } label: {
                            Label("Import", systemImage: "plus")
                        }
                    }
                }
            }
            .fileImporter(isPresented: $isImporting, allowedContentTypes: [.pdf], allowsMultipleSelection: false) { result in
                viewModel.handleImport(result: result)
            }
            .alert("Thông báo", isPresented: $viewModel.showAlert) {
                Button("Ok", role: .cancel) {}
            } message: {
                Text(viewModel.alertMessage)
            }
        }
    }
}

#Preview {
    PDFImportView(context: try! ModelContainer(for: QuizSet.self).mainContext)
}
