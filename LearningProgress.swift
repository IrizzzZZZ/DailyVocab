
import Foundation

struct LearningProgress: Codable {
    var currentIndex: Int = 0
    var isCompleted: Bool = false
    var lastStudyDate: String = ""
    var dailyLearnedCount: Int = 0
}

