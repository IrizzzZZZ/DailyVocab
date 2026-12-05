import SwiftUI

import Foundation

struct QuizRecord: Codable, Identifiable {
    var id = UUID()
    var score: Int
    var totalQuestions: Int
    var date: Date
}

