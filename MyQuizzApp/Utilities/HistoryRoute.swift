//
//  HistoryRoute.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 12/7/25.
//

import Foundation

enum HistoryRoute: Hashable {
    case detail(QuizHistory)
    case chart(QuizHistory)
}
