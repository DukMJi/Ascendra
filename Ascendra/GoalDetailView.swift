import SwiftUI

// Detailed view for a single goal.
struct GoalDetailView: View
{
    let goal: Goal
    
    @AppStorage("selectedTheme") private var selectedTheme = AppTheme.core.rawValue
    
    var currentTheme: AppTheme
    {
        return AppTheme(rawValue: selectedTheme) ?? .core
    }
    
    var themeBackground: Color
    {
        return ThemeManager.background(for: currentTheme)
    }
    
    var themeCard: Color
    {
        return ThemeManager.card(for: currentTheme)
    }
    
    var themeAccent: Color
    {
        return ThemeManager.accent(for: currentTheme)
    }
    
    var themeSecondaryText: Color
    {
        return ThemeManager.secondaryText(for: currentTheme)
    }
    
    var body: some View
    {
        ZStack
        {
            themeBackground
                .ignoresSafeArea()
            
            ScrollView
            {
                VStack(alignment: .leading, spacing: 24)
                {
                    HStack(spacing: 12)
                    {
                        Image(systemName: goal.icon)
                            .font(.largeTitle)
                            .foregroundColor(themeAccent)
                        
                        Text(goal.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 12)
                    {
                        Text("Reward")
                            .font(.headline)
                            .foregroundColor(themeSecondaryText)
                        
                        Text(goal.reward.isEmpty ? "No reward selected" : goal.reward)
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(themeCard)
                    .cornerRadius(20)
                    
                    VStack(alignment: .leading, spacing: 12)
                    {
                        Text("Progress")
                            .font(.headline)
                            .foregroundColor(themeSecondaryText)
                        
                        ProgressView(value: goal.progressPercent)
                            .tint(themeAccent)
                        
                        Text("\(goal.currentProgress) / \(goal.targetProgress)")
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(themeCard)
                    .cornerRadius(20)
                    
                    Spacer()
                }
                .padding()
            }
        }
        .navigationTitle("Goal Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview
{
    GoalDetailView(
        goal: Goal(
            title: "Lose 10 Pounds",
            icon: "target",
            currentProgress: 0,
            targetProgress: 10,
            reward: "Vacation"
        )
    )
}
