import SwiftUI

import Foundation

struct QuizQuestion: Identifiable {
    let id = UUID()
    let word: String
    let options: [String]
    let correctAnswer: Int
    
    var answer: String {
        options[correctAnswer]
    }
}

