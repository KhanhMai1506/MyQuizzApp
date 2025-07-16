//
//  QuizModel.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 8/7/25.
//

import Foundation
import SwiftUI

enum QuizMode: String, Identifiable, CaseIterable, Codable {
    case practice
    case test
    
    var id: String { rawValue }
    var label: String {
        switch self {
            case .practice:
                return "Ôn tập"
            case .test:
                return "Kiểm tra"
        }
    }
    
    var description: String {
        switch self {
            case .practice:
                return """
                🔄 **Ôn tập** là chế độ luyện tập linh hoạt, cho phép bạn chọn đáp án và xem kết quả **ngay lập tức** sau mỗi câu. \
                Bạn có thể học lại, hiểu rõ kiến thức và không bị giới hạn thời gian.
                """
            case .test:
                return """
                ⏳ **Kiểm tra** là chế độ thi nghiêm túc với giới hạn thời gian. \
                Bạn sẽ **không thấy kết quả** cho đến khi làm xong toàn bộ bài. \
                Kết thúc, hệ thống sẽ **chấm điểm tự động** và hiển thị thống kê.
                """
        }
    }
    
    var supportsTimeLimit: Bool {
        self == .test
    }
}
