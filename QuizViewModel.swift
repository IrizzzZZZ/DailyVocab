
import SwiftUI

@MainActor
final class QuizViewModel: ObservableObject {
    
    // MARK: - Questions
    
    let questions: [QuizQuestion] = [
        QuizQuestion(
            word: "Perseverance",
            options: ["好奇心", "坚持不懈", "抱负", "非凡的"],
            correctAnswer: 1
        ),
        QuizQuestion(
            word: "Curiosity",
            options: ["好奇心", "勇气", "耐心", "成功"],
            correctAnswer: 0
        ),
        QuizQuestion(
            word: "Resilient",
            options: ["聪明的", "温柔的", "有韧性的", "困难的"],
            correctAnswer: 2
        ),
        QuizQuestion(
            word: "Ambition",
            options: ["机会", "抱负", "习惯", "知识"],
            correctAnswer: 1
        ),
        QuizQuestion(
            word: "Remarkable",
            options: ["普通的", "安静的", "困难的", "非凡的"],
            correctAnswer: 3
        ),
        QuizQuestion(
            word: "Determined",
            options: ["犹豫的", "坚定的", "疲惫的", "友好的"],
            correctAnswer: 1
        ),
        QuizQuestion(
            word: "Confidence",
            options: ["自信", "耐心", "经验", "勇气"],
            correctAnswer: 0
        ),
        QuizQuestion(
            word: "Achievement",
            options: ["挑战", "计划", "成就", "目标"],
            correctAnswer: 2
        ),
        QuizQuestion(
            word: "Creative",
            options: ["独立的", "聪明的", "勇敢的", "有创造力的"],
            correctAnswer: 3
        ),
        QuizQuestion(
            word: "Independent",
            options: ["依赖的", "独立的", "坚定的", "非凡的"],
            correctAnswer: 1
        )
    ]
    
    // MARK: - State
    
    @Published private(set) var questionIndex = 0
    @Published private(set) var selectedAnswer: Int? = nil
    @Published private(set) var score = 0
    @Published private(set) var finished = false
    @Published private(set) var records: [QuizRecord] = []
    
    private let recordsKey = "quizRecords"
    
    init() {
        loadRecords()
    }
    
    // MARK: - Answer
    
    func chooseAnswer(_ index: Int) {
        guard !finished else { return }
        guard selectedAnswer == nil else { return }
        guard questions.indices.contains(questionIndex) else { return }
        guard questions[questionIndex].options.indices.contains(index) else { return }
        
        selectedAnswer = index
        
        if index == questions[questionIndex].correctAnswer {
            score += 1
        }
    }
    
    // MARK: - Next Question
    
    func nextQuestion() {
        guard !finished else { return }
        guard selectedAnswer != nil else { return }
        
        if questionIndex == questions.count - 1 {
            finishQuiz()
        } else {
            questionIndex += 1
            selectedAnswer = nil
        }
    }
    
    // MARK: - Finish Quiz
    
    private func finishQuiz() {
        finished = true
        
        let defaults = UserDefaults.standard
        
        let oldBest = defaults.integer(forKey: "bestScore")
        let oldTotal = defaults.integer(forKey: "totalQuizzes")
        
        defaults.set(max(score, oldBest), forKey: "bestScore")
        defaults.set(oldTotal + 1, forKey: "totalQuizzes")
        
        let newRecord = QuizRecord(
            score: score,
            totalQuestions: questions.count,
            date: Date()
        )
        
        records.append(newRecord)
        saveRecords()
    }
    
    // MARK: - Save Records
    
    private func saveRecords() {
        if let data = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(data, forKey: recordsKey)
        }
    }
    
    // MARK: - Load Records
    
    private func loadRecords() {
        guard let data = UserDefaults.standard.data(forKey: recordsKey),
              let savedRecords = try? JSONDecoder().decode(
                [QuizRecord].self,
                from: data
              ) else {
            return
        }
        
        records = savedRecords
    }
    
    // MARK: - Restart
    
    func restart() {
        questionIndex = 0
        selectedAnswer = nil
        score = 0
        finished = false
    }
}

