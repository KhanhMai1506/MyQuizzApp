//
//  QuizModeFilter.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 13/7/25.
//

import Foundation

enum QuizModeFilter: String, CaseIterable {
    case all = "Tất cả"
    case test = "Kiểm tra"
    case practice = "Ôn tập"
    
    var label: String {
        switch self {
            case .all: return "Tất cả"
            case .test: return "Kiểm tra"
            case .practice: return "Ôn tập"
        }
    }
    
    var quizMode: QuizMode? {
        switch self {
            case .all: return nil
            case .test: return .test
            case .practice: return .practice
        }
    }
    
}
