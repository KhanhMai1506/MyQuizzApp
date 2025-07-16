import SwiftUI

struct QuizHistoryRowView: View {
    @Bindable var history: QuizHistory
    var onRouteSelected: (HistoryRoute) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(history.quizSetTitle)
                    .font(.headline)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                HStack(spacing: 10) {
                    Button {
                        history.isFavorite.toggle()
                    } label: {
                        Image(systemName: history.isFavorite ? "star.fill" : "star")
                            .foregroundStyle(.yellow)
                            .imageScale(.medium)
                    }
                    .buttonStyle(.plain)
                    .animation(.bouncy, value: history.isFavorite)
                    
                    Menu {
                        Button("Chi tiết lịch sử") {
                            onRouteSelected(.detail(history))
                        }
                        
                        Button("Thống kê") {
                            onRouteSelected(.chart(history))
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.title)
                            .foregroundStyle(.gray)
                    }
                }
            }
            
            HStack(spacing: 12) {
                Label {
                    Text(history.mode == .test ? "Kiểm tra" : "Ôn tập")
                } icon: {
                    Image(systemName: history.mode == .test ? "checklist" : "book")
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
                
                Spacer(minLength: 0)
                
                HStack(spacing: 4) {
                    Image(systemName: "checkmark.circle.fill")
                    Text("\(history.score)/\(history.total)")
                }
                .font(.subheadline.bold())
                .foregroundColor(.blue)
            }
            
            HStack(spacing: 12) {
                Label(history.date.formatted(date: .abbreviated, time: .shortened), systemImage: "calendar")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                
                if history.mode == .test {
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                        Text(formattedDuration(history.durationInSeconds))
                    }
                    .font(.footnote)
                    .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
    }
    
    private func formattedDuration(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let seconds = seconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

#Preview {
    QuizHistoryRowView(history: QuizHistory.sampleQuizHistory) { route in
        print("Print route")
    }
}
