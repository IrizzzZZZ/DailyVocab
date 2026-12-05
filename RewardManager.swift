
import Foundation
import SwiftUI

@MainActor
final class RewardManager: ObservableObject {
    
    @Published var cocoaBeans: Int = 0
    @Published var prismBalls: Int = 0
    
    private let cocoaKey = "cocoaBeans"
    private let prismKey = "prismBalls"
    
    init() {
        loadRewards()
    }
    
    // MARK: - Load Rewards
    
    private func loadRewards() {
        cocoaBeans = UserDefaults.standard.integer(forKey: cocoaKey)
        prismBalls = UserDefaults.standard.integer(forKey: prismKey)
    }
    
    // MARK: - Earn Cocoa Beans
    
    func earnCocoaBeans(_ amount: Int = 1) {
        guard amount > 0 else { return }
        
        cocoaBeans += amount
        
        saveRewards()
        
        print("Cocoa Beans: \(cocoaBeans)")
    }
    
    // MARK: - Exchange Prism Ball
    
    func exchangePrismBall() -> Bool {
        guard cocoaBeans >= 10 else {
            return false
        }
        
        cocoaBeans -= 10
        prismBalls += 1
        
        saveRewards()
        
        return true
    }
    
    // MARK: - Save Rewards
    
    private func saveRewards() {
        UserDefaults.standard.set(cocoaBeans, forKey: cocoaKey)
        UserDefaults.standard.set(prismBalls, forKey: prismKey)
    }
}

