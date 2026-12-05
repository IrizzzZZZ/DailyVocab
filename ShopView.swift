import SwiftUI


struct ShopView: View {
    
    @ObservedObject var rewardManager: RewardManager
    
    @State private var message = ""
    
    private let green = Color(red: 0.35, green: 0.72, blue: 0.40)
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                
                // Header
                VStack(spacing: 10) {
                    Image(systemName: "storefront.fill")
                        .font(.system(size: 45))
                        .foregroundColor(green)
                    
                    Text("Reward Shop")
                        .font(.largeTitle)
                        .bold()
                    
                    Text("Exchange your rewards!")
                        .foregroundColor(.secondary)
                }
                .padding(.top, 20)
                
                // Balance
                HStack(spacing: 15) {
                    balanceCard(
                        icon: "🍃",
                        title: "Cocoa Beans",
                        amount: rewardManager.cocoaBeans
                    )
                    
                    balanceCard(
                        icon: "🔮",
                        title: "Prism Balls",
                        amount: rewardManager.prismBalls
                    )
                }
                
                // Prism Ball Product
                VStack(spacing: 18) {
                    Text("SPECIAL ITEM")
                        .font(.caption)
                        .bold()
                        .foregroundColor(.purple)
                    
                    Text("🔮")
                        .font(.system(size: 85))
                    
                    Text("Prism Ball")
                        .font(.title)
                        .bold()
                    
                    Text("A mysterious ball with sparkling power")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    Divider()
                    
                    HStack {
                        Text("Exchange Cost")
                            .foregroundColor(.secondary)
                        
                        Spacer()
                        
                        Text("🍃 10 Cocoa Beans")
                            .bold()
                    }
                    
                    Button {
                        if rewardManager.exchangePrismBall() {
                            message = "Successfully exchanged! 🔮"
                        } else {
                            message = "Not enough Cocoa Beans!"
                        }
                    } label: {
                        Text("Exchange for 1 Prism Ball")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                rewardManager.cocoaBeans >= 10
                                ? green : Color.gray
                            )
                            .cornerRadius(16)
                    }
                    .disabled(rewardManager.cocoaBeans < 10)
                    
                    if !message.isEmpty {
                        Text(message)
                            .font(.subheadline)
                            .foregroundColor(
                                message.contains("Successfully")
                                ? green : .red
                            )
                    }
                }
                .padding(22)
                .background(Color.purple.opacity(0.07))
                .cornerRadius(24)
                
                Text("More special items coming soon...")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 20)
            }
            .padding()
        }
        .navigationTitle("Shop")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // Balance Card
    private func balanceCard(
        icon: String,
        title: String,
        amount: Int
    ) -> some View {
        VStack(spacing: 10) {
            Text(icon)
                .font(.system(size: 35))
            
            Text("\(amount)")
                .font(.title)
                .bold()
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.08))
        .cornerRadius(18)
    }
}

