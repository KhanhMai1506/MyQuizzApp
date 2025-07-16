//
//  HistoryFilterBarView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 13/7/25.
//

import SwiftUI

struct HistoryFilterBarView: View {
    @Binding var selectedMode: QuizModeFilter
    @Binding var showFavoritesOnly: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            Picker("Chế độ", selection: $selectedMode) {
                ForEach(QuizModeFilter.allCases, id: \.self) { mode in
                    Text(mode.rawValue)
                        .tag(mode)
                }
            }
            .pickerStyle(.segmented)
            
            Toggle(isOn: $showFavoritesOnly) {
                Label("Chỉ hiển thị mục yêu thích", systemImage: "star.fill")
            }
            .toggleStyle(.automatic)
            .padding(.top, 4)
        }
        .animation(.smooth, value: selectedMode)
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

#Preview {
    HistoryFilterBarView(selectedMode: .constant(.test), showFavoritesOnly: .constant(true))
}
