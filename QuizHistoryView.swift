
import SwiftUI

struct QuizHistoryView: View {
    
    @StateObject private var viewModel = QuizViewModel()
    
    private var averageScore: Double {
        guard !viewModel.records.isEmpty else { return 0 }
        
        let total = viewModel.records.reduce(0) {
            $0 + $1.score
        }
        
        return Double(total) / Double(viewModel.records.count)
    }
    
    private var bestScore: Int {
        viewModel.records.map { $0.score }.max() ?? 0
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 22) {
                    
                    // MARK: - Statistics
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Your Statistics")
                            .font(.title2)
                            .bold()
                        
                        HStack(spacing: 12) {
                            statisticCard(
                                title: "Quizzes",
                                value: "\(viewModel.records.count)",
                                icon: "doc.text.fill"
                            )
                            
                            statisticCard(
                                title: "Average",
                                value: String(format: "%.1f/5", averageScore),
                                icon: "chart.bar.fill"
                            )
                            
                            statisticCard(
                                title: "Best",
                                value: "\(bestScore)/5",
                                icon: "trophy.fill"
                            )
                        }
                    }
                    
                    // MARK: - History
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Recent Quizzes")
                            .font(.title2)
                            .bold()
                        
                        if viewModel.records.isEmpty {
                            ContentUnavailableView(
                                "No Quiz History Yet",
                                systemImage: "clock.arrow.circlepath",
                                description: Text("Complete a quiz to see your results here")
                            )
                        } else {
                            ForEach(Array(viewModel.records.reversed())) { record in
                                HStack(spacing: 15) {
                                    
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.title)
                                        .foregroundColor(.blue)
                                    
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("Quiz Completed")
                                            .font(.headline)
                                        
                                        Text(record.date.formatted(
                                            date: .abbreviated,
                                            time: .shortened
                                        ))
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    }
                                    
                                    Spacer()
                                    
                                    Text("\(record.score)/\(record.totalQuestions)")
                                        .font(.title3)
                                        .bold()
                                        .foregroundColor(.blue)
                                }
                                .padding()
                                .background(Color.blue.opacity(0.08))
                                .cornerRadius(15)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Quiz History")
        }
    }
    
    // MARK: - Statistic Card
    
    func statisticCard(
        title: String,
        value: String,
        icon: String
    ) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(value)
                .font(.headline)
                .bold()
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.blue.opacity(0.08))
        .cornerRadius(15)
    }
}

