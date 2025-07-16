//
//  HistoryListViewModel.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 13/7/25.
//

import Observation
import SwiftData

@Observable
class HistoryListViewModel {
    var searchText: String = ""
    var selectedMode: QuizModeFilter = .all
    var showFavouritesOnly: Bool = false
    
    func filteredHistories(from histories: [QuizHistory]) -> [QuizHistory] {
        histories.filter { history in
            let matchesSearch = searchText.isEmpty || history.quizSetTitle.localizedCaseInsensitiveContains(searchText)
            let matchesMode = selectedMode == .all || history.mode == selectedMode.quizMode
            let matchesFavouritesOnly = !showFavouritesOnly || history.isFavorite
            return matchesSearch && matchesMode && matchesFavouritesOnly
        }
    }
}
