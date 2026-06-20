import SwiftUI
import SwiftData

struct HistoryListView: View {
    @Query(sort: \QuizHistory.date, order: .reverse, animation: .easeInOut) var histories: [QuizHistory]
    @Environment(\.modelContext) var context
    @State private var showFilterBar: Bool = false
    @State private var viewModel = HistoryListViewModel()
    @State private var path: [HistoryRoute] = []
    
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                if showFilterBar {
                    ExpandableFilterBarView(selectedMode: $viewModel.selectedMode, showFavoritesOnly: $viewModel.showFavouritesOnly)
                        .transition(.move(edge: .top).combined(with: .blurReplace))
                        .padding(.horizontal)
                        .padding(.top, 4)
                }
                
                Group {
                    if histories.isEmpty {
                        ContentUnavailableView(
                            "📭 Chưa có lịch sử làm bài",
                            systemImage: "clock.arrow.circlepath",
                            description: Text("Hãy bắt đầu một bài thi để ghi lại kết quả tại đây.")
                        )
                    } else {
                        List {
                            ForEach(viewModel.filteredHistories(from: histories)) { history in
                                QuizHistoryRowView(history: history) { route in
                                    path.append(route)
                                }
                                .padding(.vertical, 8)
                                .listRowSeparator(.hidden) // ẩn dòng kẻ
                                .listRowInsets(.init(top: 0, leading: 16, bottom: 0, trailing: 16)) // viền lề row
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        context.delete(history)
                                    } label: {
                                        Label("Xoá", systemImage: "trash")
                                    }
                                }
                            }
                            
                        }
                        .listStyle(.plain)
                        .animation(.easeInOut, value: histories)
                        .searchable(text: $viewModel.searchText, prompt: "Tìm theo tên bộ đề....")
                    }
                }
                
            }
            .navigationTitle("📊 Lịch sử làm bài")
            .navigationDestination(for: HistoryRoute.self) { route in
                switch route {
                    case .detail(let history):
                        DetailsHistoryView(history: history)
                    case .chart(let history):
                        StatisticsView(history: history)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation {
                            showFilterBar.toggle()
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                            Text("Bộ lọc")
                        }
                    }
                    
                }
            }
        }
    }
}

#Preview {
    HistoryListView()
}
