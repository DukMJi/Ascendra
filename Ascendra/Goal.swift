import Foundation

// Goal struct, Identifiable lets SwiftUI use it inside ForEach.
// Save/load with Codable through JSON.
struct Goal: Identifiable, Codable
{
    var id: UUID
    var title: String
    var isCheckedIn: Bool = false
    var icon: String = "target"
    var hasCompletedToday: Bool = false
    
    // Tracks progress toward a reward.
    // Example:
    // Current = 14
    // Target = 20
    // Progress = 70%
    var currentProgress: Int = 0
    
    // Amount needed to complete the goal.
    var targetProgress: Int = 10
    
    // Personal reward earned after finishing.
    var reward: String = ""
    
    // Calculates progress as a value between 0 and 1.
    // Used by SwiftUI progress bars.
    var progressPercent: Double
    {
        if targetProgress <= 0
        {
            return 0
        }
        
        return min(Double(currentProgress) / Double(targetProgress), 1.0)
    }
    
    // Creates new goal.
    // If no id given, automatically create new UUID.
    // New goals start unchecked by default.
    init(
        id: UUID = UUID(),
        title: String,
        isCheckedIn: Bool = false,
        icon: String = "target",
        
        // Progress starts at zero by default.
        currentProgress: Int = 0,
        
        // Total amount needed to complete the goal.
        targetProgress: Int = 10,
        
        // Reward is optional when creating a goal.
        reward: String = ""
    )
    {
        self.id = id
        self.title = title
        self.isCheckedIn = isCheckedIn
        self.icon = icon
        
        self.currentProgress = currentProgress
        self.targetProgress = targetProgress
        self.reward = reward
    }
}
