//
//  AnswerStat.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 12/7/25.
//

import Foundation
import SwiftUI

struct AnswerStat: Identifiable {
    let id = UUID()
    let label: String
    let value: Int
    let color: Color
}
