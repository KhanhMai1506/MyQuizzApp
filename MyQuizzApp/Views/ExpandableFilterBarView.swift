//
//  ExpandableFilterBarView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 13/7/25.
//

import SwiftUI

struct ExpandableFilterBarView: View {
    @Binding var selectedMode: QuizModeFilter
    @Binding var showFavoritesOnly: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Picker("Chế độ", selection: $selectedMode) {
                ForEach(QuizModeFilter.allCases, id: \.self) { mode in
                    Text(mode.rawValue)
                        .tag(mode)
                }
            }
            .pickerStyle(.segmented)
            
            Toggle(isOn: $showFavoritesOnly) {
                Label("Chỉ hiển thị bộ đề yêu thích", systemImage: "star.fill")
            }
            .font(.callout)
            .tint(.blue)
            .padding(.top, 10)
        }
        .animation(.spring, value: selectedMode)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .shadow(radius: 1)
    }
}

#Preview {
    ExpandableFilterBarView(selectedMode: .constant(.practice), showFavoritesOnly: .constant(true))
}
