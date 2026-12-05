DailyVocab 🌱

A gamified vocabulary learning app built with SwiftUI

DailyVocab is a vocabulary learning app designed to make English learning more engaging through interactive quizzes, progress tracking, and a simple reward system.

✨ Features

* Vocabulary Learning — Learn 10 English words with Chinese translations
* Interactive Quiz — Test vocabulary knowledge through 10 multiple-choice questions
* Progress Tracking — Save daily learning progress locally
* Quiz History — Record quiz results and display performance statistics
* Reward System — Earn Cocoa Beans by learning vocabulary
* Reward Shop — Exchange 10 Cocoa Beans for 1 Prism Ball
* Local Data Persistence — Store learning progress, quiz records, and rewards using UserDefaults

🛠 Tech Stack

* Swift
* SwiftUI
* UserDefaults
* Codable
* JSONEncoder / JSONDecoder
* NavigationStack

📁 Project Structure

File    Responsibility
ContentView.swift    Home screen and navigation
LearningView.swift    Vocabulary learning interface
QuizView.swift    Quiz interface
QuizViewModel.swift    Quiz logic and state management
QuizQuestion.swift    Quiz question model
Vocabulary.swift    Vocabulary data model
LearningProgress.swift    Learning progress model
QuizRecord.swift    Quiz history data model
QuizHistoryView.swift    Quiz history and statistics
RewardManager.swift    Reward management and persistence
ShopView.swift    Reward exchange shop
MyApp.swift    App entry point

🎮 Reward System

DailyVocab includes two collectible resources:

* 🍃 Cocoa Beans — Earned by completing vocabulary learning activities
* 🔮 Prism Balls — Obtained by exchanging Cocoa Beans in the shop

Exchange rate: 10 Cocoa Beans = 1 Prism Ball

💾 Data Persistence

The app uses UserDefaults to store user progress and reward information locally.

Codable models and JSON encoding/decoding are used to persist learning progress and quiz history.

🚀 Development

Developed using SwiftUI in Swift Playgrounds on iPad.

The core features have been implemented and tested.

🌱 Future Improvements

* Custom mascot illustrations
* More vocabulary levels
* Additional reward items
* Improved visual design and animations
* More learning statistics

⸻

DailyVocab — Little steps, big progress!
