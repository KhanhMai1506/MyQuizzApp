//
//  ImportError.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 8/7/25.
//

import Foundation

enum ImportError: LocalizedError {
    case invalidFileType
    case unreadablePDF
    case emptyQuestionSet
    
    var errorDescription: String? {
        switch self {
            case .invalidFileType:
                return "File không phải là PDF"
            case .unreadablePDF:
                return "Không thể đọc nội dung file PDF"
            case .emptyQuestionSet:
                return "File PDF không có câu hỏi nào"
        }
    }
}
