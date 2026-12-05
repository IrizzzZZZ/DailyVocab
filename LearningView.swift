
import SwiftUI

struct LearningView: View {
    
    @State private var showMeaning = false
    @State private var progress = LearningProgress()
    @State private var rewardedWordIndices: Set<Int> = []
    
    @StateObject private var rewardManager = RewardManager()
    
    private let progressKey = "learningProgress"
    
    private let words = [
        ("Perseverance", "坚持不懈"),
        ("Curiosity", "好奇心"),
        ("Resilient", "有韧性的"),
        ("Ambition", "抱负"),
        ("Remarkable", "非凡的"),
        ("Determined", "坚定的"),
        ("Confidence", "自信"),
        ("Achievement", "成就"),
        ("Creative", "有创造力的"),
        ("Independent", "独立的")
    ]
    
    private var currentIndex: Int {
        progress.currentIndex
    }
    
    private var isCompleted: Bool {
        progress.isCompleted
    }
    
    private var todayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
    
    private var rewardedWordsKey: String {
        "rewardedWords-\(todayString)"
    }
    
    var body: some View {
        VStack(spacing: 25) {
            
            // Cocoa Beans Balance
            HStack {
                Spacer()
                
                Image(systemName: "circle.fill")
                    .foregroundColor(.brown)
                
                Text("Cocoa Beans")
                    .font(.headline)
                
                Text("\(rewardManager.cocoaBeans)")
                    .font(.headline)
                    .foregroundColor(.brown)
            }
            
            if isCompleted {
                Spacer()
                
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 75))
                    .foregroundColor(.green)
                
                Text("Learning Completed!")
                    .font(.largeTitle)
                    .bold()
                
                Text("You've learned all 10 words today")
                    .foregroundColor(.secondary)
                
                Text("Daily Progress: \(progress.dailyLearnedCount) / 10")
                    .font(.headline)
                    .foregroundColor(.green)
                
                Text("🍫 Cocoa Beans: \(rewardManager.cocoaBeans)")
                    .font(.headline)
                    .foregroundColor(.brown)
                
                Button("Learn Again") {
                    progress.currentIndex = 0
                    progress.isCompleted = false
                    showMeaning = false
                    saveProgress()
                }
                .buttonStyle(.borderedProminent)
                
                // Development testing button
                Button("Reset Today's Test") {
                    resetToday()
                }
                .buttonStyle(.bordered)
                .tint(.red)
                
                Spacer()
                
            } else {
                Text("Today's Vocabulary")
                    .font(.title)
                    .bold()
                
                Text("\(currentIndex + 1) / \(words.count)")
                    .foregroundColor(.secondary)
                
                Spacer()
                
                VStack(spacing: 25) {
                    Text(words[currentIndex].0)
                        .font(.largeTitle)
                        .bold()
                        .minimumScaleFactor(0.6)
                        .lineLimit(1)
                    
                    if showMeaning {
                        Text(words[currentIndex].1)
                            .font(.title2)
                            .foregroundColor(.green)
                    }
                    
                    Button(showMeaning ? "Hide Meaning" : "Show Meaning") {
                        showMeaning.toggle()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 250)
                .background(Color.green.opacity(0.08))
                .cornerRadius(20)
                
                Spacer()
                
                Text("Daily Progress: \(progress.dailyLearnedCount) / 10")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                ProgressView(
                    value: Double(progress.dailyLearnedCount),
                    total: 10
                )
                .tint(.green)
                
                Button(currentIndex == words.count - 1 ? "Finish Learning" : "Next Word") {
                    completeCurrentWord()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .navigationTitle("Learning")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadProgress()
        }
    }
    
    // MARK: - Complete Word and Earn Reward
    
    private func completeCurrentWord() {
        
        if !rewardedWordIndices.contains(currentIndex) {
            rewardManager.earnCocoaBeans(1)
            rewardedWordIndices.insert(currentIndex)
            progress.dailyLearnedCount += 1
            saveRewardedWords()
        }
        
        if currentIndex == words.count - 1 {
            progress.isCompleted = true
        } else {
            progress.currentIndex += 1
        }
        
        showMeaning = false
        saveProgress()
    }
    
    // MARK: - Reset Today's Test
    
    private func resetToday() {
        progress = LearningProgress()
        progress.lastStudyDate = todayString
        
        rewardedWordIndices.removeAll()
        
        UserDefaults.standard.removeObject(forKey: rewardedWordsKey)
        
        saveRewardedWords()
        saveProgress()
        
        showMeaning = false
    }
    
    // MARK: - Load Progress
    
    private func loadProgress() {
        
        if let data = UserDefaults.standard.data(forKey: progressKey),
           let savedProgress = try? JSONDecoder().decode(
            LearningProgress.self,
            from: data
           ),
           savedProgress.lastStudyDate == todayString,
           (0..<words.count).contains(savedProgress.currentIndex) {
            
            progress = savedProgress
            
        } else {
            progress = LearningProgress()
            progress.lastStudyDate = todayString
            saveProgress()
        }
        
        loadRewardedWords()
    }
    
    // MARK: - Load Rewarded Words
    
    private func loadRewardedWords() {
        
        if let data = UserDefaults.standard.data(forKey: rewardedWordsKey),
           let savedIndices = try? JSONDecoder().decode(
            [Int].self,
            from: data
           ) {
            
            rewardedWordIndices = Set(savedIndices)
            
        } else {
            
            // Prevent duplicate rewards for previous progress
            
            if progress.isCompleted {
                rewardedWordIndices = Set(words.indices)
            } else {
                rewardedWordIndices = Set(0..<progress.currentIndex)
            }
            
            saveRewardedWords()
        }
    }
    
    // MARK: - Save Rewarded Words
    
    private func saveRewardedWords() {
        
        let indices = Array(rewardedWordIndices)
        
        if let data = try? JSONEncoder().encode(indices) {
            UserDefaults.standard.set(data, forKey: rewardedWordsKey)
        }
    }
    
    // MARK: - Save Progress
    
    private func saveProgress() {
        
        progress.lastStudyDate = todayString
        
        if let data = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(data, forKey: progressKey)
        }
    }
}

