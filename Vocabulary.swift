import SwiftUI

import Foundation

struct Vocabulary: Identifiable {
    let id = UUID()
    let word: String
    let meaning: String
    let example: String
    
    static let sampleWords = [
        Vocabulary(
            word: "Perseverance",
            meaning: "坚持不懈",
            example: "Perseverance leads to success."
        ),
        Vocabulary(
            word: "Curiosity",
            meaning: "好奇心",
            example: "Curiosity helps us learn."
        ),
        Vocabulary(
            word: "Resilient",
            meaning: "有韧性的",
            example: "She is a resilient person."
        ),
        Vocabulary(
            word: "Ambition",
            meaning: "抱负",
            example: "His ambition is to become an engineer."
        ),
        Vocabulary(
            word: "Remarkable",
            meaning: "非凡的",
            example: "It was a remarkable achievement."
        )
    ]
}

