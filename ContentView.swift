
import SwiftUI

struct ContentView: View {
    
    @AppStorage("bestScore") private var bestScore = 0
    @AppStorage("totalQuizzes") private var totalQuizzes = 0
    
    @State private var dailyLearnedCount = 0
    @StateObject private var rewardManager = RewardManager()
    
    private let green = Color(red: 0.35, green: 0.72, blue: 0.40)
    private let progressKey = "learningProgress"
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("DailyVocab")
                                .font(.largeTitle)
                                .bold()
                            
                            Text("Little steps, big progress!")
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "leaf.fill")
                            .font(.system(size: 35))
                            .foregroundColor(green)
                    }
                    
                    // Rewards
                    HStack(spacing: 15) {
                        rewardCard(
                            icon: "🍃",
                            title: "Cocoa Beans",
                            amount: rewardManager.cocoaBeans,
                            color: Color(red: 0.65, green: 0.42, blue: 0.22)
                        )
                        
                        rewardCard(
                            icon: "🔮",
                            title: "Prism Balls",
                            amount: rewardManager.prismBalls,
                            color: Color.purple
                        )
                    }
                    
                    // Reward Shop
                    NavigationLink(destination: ShopView(rewardManager: rewardManager)) {
                        HStack {
                            Image(systemName: "bag.fill")
                            Text("Visit Reward Shop")
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .font(.headline)
                        .foregroundColor(.purple)
                        .padding()
                        .background(Color.purple.opacity(0.10))
                        .cornerRadius(16)
                    }
                    .buttonStyle(.plain)
                    
                    // Daily Goal
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("🌱 Today's Goal")
                                .font(.title3)
                                .bold()
                            
                            Spacer()
                            
                            Text("\(dailyLearnedCount) / 10")
                                .font(.headline)
                                .foregroundColor(green)
                        }
                        
                        ProgressView(
                            value: Double(dailyLearnedCount),
                            total: 10
                        )
                        .tint(green)
                        
                        Text("You're growing! Keep learning.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(green.opacity(0.10))
                    .cornerRadius(20)
                    
                    // Learning Path
                    VStack(alignment: .leading, spacing: 18) {
                        Text("Your Learning Path")
                            .font(.title2)
                            .bold()
                        
                        NavigationLink(destination: LearningView()) {
                            pathItem(
                                number: "01",
                                title: "Vocabulary Basics",
                                subtitle: "Learn new words",
                                icon: "book.fill",
                                color: green
                            )
                        }
                        .buttonStyle(.plain)
                        
                        NavigationLink(destination: QuizView()) {
                            pathItem(
                                number: "02",
                                title: "Word Challenge",
                                subtitle: "Test your knowledge",
                                icon: "star.fill",
                                color: .orange
                            )
                        }
                        .buttonStyle(.plain)
                    }
                    
                    // Progress
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Your Progress")
                            .font(.title2)
                            .bold()
                        
                        HStack {
                            statistic(
                                value: "\(totalQuizzes)",
                                title: "Quizzes",
                                icon: "checkmark.circle.fill"
                            )
                            
                            Spacer()
                            
                            statistic(
                                value: "\(bestScore)/10",
                                title: "Best Score",
                                icon: "trophy.fill"
                            )
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(20)
                    }
                    
                    // Main Buttons
                    NavigationLink(destination: LearningView()) {
                        mainButton("Start Learning", icon: "book.fill")
                    }
                    
                    NavigationLink(destination: QuizView()) {
                        mainButton("Start Quiz", icon: "star.fill")
                    }
                    
                    NavigationLink(destination: QuizHistoryView()) {
                        HStack {
                            Image(systemName: "clock.arrow.circlepath")
                            Text("Quiz History")
                        }
                        .font(.headline)
                        .foregroundColor(green)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(green.opacity(0.10))
                        .cornerRadius(16)
                    }
                }
                .padding()
            }
            .background(Color(uiColor: .systemBackground))
            .navigationBarHidden(true)
        }
        .tint(green)
        .onAppear {
            loadDailyProgress()
        }
    }
    
    // Reward Card
    private func rewardCard(
        icon: String,
        title: String,
        amount: Int,
        color: Color
    ) -> some View {
        HStack(spacing: 10) {
            Text(icon)
                .font(.system(size: 30))
            
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text("\(amount)")
                    .font(.title2)
                    .bold()
                    .foregroundColor(color)
            }
            
            Spacer(minLength: 0)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.gray.opacity(0.08))
        .cornerRadius(18)
    }
    
    // Load Daily Progress
    private func loadDailyProgress() {
        guard let data = UserDefaults.standard.data(forKey: progressKey),
              let savedProgress = try? JSONDecoder().decode(
                LearningProgress.self,
                from: data
              ) else {
            dailyLearnedCount = 0
            return
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let today = formatter.string(from: Date())
        
        if savedProgress.lastStudyDate == today {
            dailyLearnedCount = savedProgress.dailyLearnedCount
        } else {
            dailyLearnedCount = 0
        }
    }
    
    // Level Card
    private func pathItem(
        number: String,
        title: String,
        subtitle: String,
        icon: String,
        color: Color
    ) -> some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 52, height: 52)
                .background(color)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 5) {
                Text("LEVEL \(number)")
                    .font(.caption)
                    .foregroundColor(color)
                
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.07))
        .cornerRadius(18)
        .contentShape(Rectangle())
    }
    
    // Statistic
    private func statistic(
        value: String,
        title: String,
        icon: String
    ) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(green)
            
            Text(value)
                .font(.title2)
                .bold()
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    // Main Button
    private func mainButton(
        _ title: String,
        icon: String
    ) -> some View {
        HStack {
            Image(systemName: icon)
            Text(title)
        }
        .font(.headline)
        .foregroundColor(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(green)
        .cornerRadius(16)
    }
}

