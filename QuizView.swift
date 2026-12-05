
import SwiftUI

struct QuizView: View {
    
    @StateObject private var viewModel = QuizViewModel()
    
    private var currentQuestion: QuizQuestion {
        viewModel.questions[viewModel.questionIndex]
    }
    
    private var isCorrect: Bool {
        viewModel.selectedAnswer == currentQuestion.correctAnswer
    }
    
    var body: some View {
        Group {
            if viewModel.finished {
                resultView
            } else {
                quizContent
            }
        }
        .navigationTitle("Vocabulary Quiz")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Quiz Content
    
    private var quizContent: some View {
        ScrollView {
            VStack(spacing: 22) {
                
                Text("Question \(viewModel.questionIndex + 1) of \(viewModel.questions.count)")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                ProgressView(
                    value: Double(viewModel.questionIndex + 1),
                    total: Double(viewModel.questions.count)
                )
                .tint(.green)
                
                Text("What does this word mean?")
                    .font(.title3)
                
                Text(currentQuestion.word)
                    .font(.largeTitle)
                    .bold()
                    .padding(.vertical, 10)
                
                // Answer Options
                VStack(spacing: 12) {
                    ForEach(currentQuestion.options.indices, id: \.self) { index in
                        Button {
                            viewModel.chooseAnswer(index)
                        } label: {
                            HStack {
                                Text(currentQuestion.options[index])
                                Spacer()
                                
                                if viewModel.selectedAnswer == index {
                                    Image(systemName:
                                            index == currentQuestion.correctAnswer
                                          ? "checkmark.circle.fill"
                                          : "xmark.circle.fill"
                                    )
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(optionColor(index))
                            .foregroundColor(.primary)
                            .cornerRadius(15)
                        }
                        .disabled(viewModel.selectedAnswer != nil)
                    }
                }
                
                // Next Question
                if viewModel.selectedAnswer != nil {
                    Button(
                        viewModel.questionIndex == viewModel.questions.count - 1
                        ? "See Results" : "Next Question"
                    ) {
                        viewModel.nextQuestion()
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(15)
                }
                
                // Bunny Feedback
                if viewModel.selectedAnswer != nil {
                    VStack(spacing: 10) {
                        
                        Image(systemName: "hare.fill")
                            .font(.system(size: 65))
                            .foregroundColor(isCorrect ? .green : .red)
                        
                        Text(isCorrect ? "Wonderful!" : "Keep Trying!")
                            .font(.title2)
                            .bold()
                            .foregroundColor(isCorrect ? .green : .red)
                        
                        Text(
                            isCorrect
                            ? "You got it right! 🌱"
                            : "The correct answer is \(currentQuestion.answer)"
                        )
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        (isCorrect ? Color.green : Color.red)
                            .opacity(0.08)
                    )
                    .cornerRadius(18)
                    .transition(.opacity.combined(with: .scale))
                }
            }
            .padding()
            .animation(.easeInOut(duration: 0.2), value: viewModel.selectedAnswer)
        }
    }
    
    // MARK: - Option Color
    
    private func optionColor(_ index: Int) -> Color {
        guard let selected = viewModel.selectedAnswer else {
            return Color.gray.opacity(0.12)
        }
        
        if index == currentQuestion.correctAnswer {
            return Color.green.opacity(0.2)
        }
        
        if index == selected {
            return Color.red.opacity(0.2)
        }
        
        return Color.gray.opacity(0.12)
    }
    
    // MARK: - Result View
    
    private var resultView: some View {
        VStack(spacing: 25) {
            
            Image(systemName: "trophy.fill")
                .font(.system(size: 65))
                .foregroundColor(.orange)
            
            Text("Quiz Completed!")
                .font(.largeTitle)
                .bold()
            
            Text("Your Score")
                .font(.title2)
            
            Text("\(viewModel.score) / \(viewModel.questions.count)")
                .font(.system(size: 45, weight: .bold))
                .foregroundColor(.green)
            
            Text(
                "You got \(viewModel.score * 100 / viewModel.questions.count)% correct"
            )
            .foregroundColor(.secondary)
            
            Button("Try Again") {
                viewModel.restart()
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

