import SwiftUI

// Main home screen.
struct ContentView: View
{
    // AppStorage saves simple values even after the app closes.
    @AppStorage("xp") private var xp = 120
    @AppStorage("streak") private var streak = 5
    @AppStorage("lastOpenedDate") private var lastOpenedDate = ""
    @AppStorage("lastCheckInDate") private var lastCheckInDate = ""
    @AppStorage("selectedTheme") private var selectedTheme = AppTheme.core.rawValue
    
    // Temp list of goals when starting app, loadGoals() will replace.
    @State private var goals: [Goal] = [
        Goal(title: "Study Coding"),
        Goal(title: "Gym"),
        Goal(title: "Read")
    ]
    
    // Controls whether the add-goal sheet is open.
    @State private var showAddGoal = false
    
    // Stores text from user when creating new goal.
    @State private var newGoalText = ""
    
    // Stores optional reward when creating a new goal.
    @State private var newGoalReward = ""
    
    // Stores progress numbers as text first because TextField uses String.
    @State private var newGoalCurrentProgress = ""
    @State private var newGoalTargetProgress = ""
    
    // Stores most recent earned badge.
    @State private var recentBadge: Badge? = nil
    
    // Stores all earned badges.
    @State private var earnedBadges: [Badge] = []
    
    @State private var checkInHistory: [CheckInRecord] = []
    
    @State private var selectedGoal: Goal? = nil
    
    var currentLevel: Int
    {
        return (xp / 100) + 1
    }
    
    var currentLevelXP: Int
    {
        return xp % 100
    }
    
    var xpNeededForNextLevel: Int
    {
        return 100
    }
    
    var levelProgress: Double
    {
        return Double(currentLevelXP) / Double(xpNeededForNextLevel)
    }
    
    var completedGoalsToday: Int
    {
        return goals.filter
        {
            $0.isCheckedIn
        }.count
    }
    
    var dailyGoalProgress: Double
    {
        if goals.count == 0
        {
            return 0.0
        }
        
        return Double(completedGoalsToday) / Double(goals.count)
    }
    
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
    
    // Text used directly on the main app background.
    var themeBackgroundText: Color
    {
        return ThemeManager.backgroundText(for: currentTheme)
    }
    
    // Text used inside theme cards.
    var themeCardText: Color
    {
        return ThemeManager.cardText(for: currentTheme)
    }
    
    var body: some View
    {
        NavigationStack
        {
            ZStack
            {
                themeBackground
                    .ignoresSafeArea()
                
                Color.clear
                    .contentShape(Rectangle())
                    .onTapGesture
                    {
                        NotificationCenter.default.post(
                            name: NSNotification.Name("CloseGoalSliders"),
                            object: nil
                        )
                    }
                
                ScrollView
                {
                    VStack(alignment: .leading, spacing: 24)
                    {
                        HStack
                        {
                            Text("Ascendra")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(themeBackgroundText)
                            
                            Spacer()
                            
                            StatCard(
                                icon: "flame.fill",
                                value: "\(streak)",
                                label: "Streak"
                            )
                            
                            StatCard(
                                icon: "bolt.fill",
                                value: "\(xp)",
                                label: "XP"
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: 12)
                        {
                            Text("Daily Thought")
                                .font(.caption)
                                .foregroundColor(themeSecondaryText)
                            
                            Text("“The secret of getting ahead is getting started.”")
                                .font(.title3)
                                .fontWeight(.semibold)
                                .foregroundColor(themeCardText)
                            
                            Text("— Mark Twain")
                                .font(.subheadline)
                                .foregroundColor(themeSecondaryText)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(themeCard)
                        .cornerRadius(20)
                        
                        DailyProgressRing(
                            completedGoals: completedGoalsToday,
                            totalGoals: goals.count,
                            progress: dailyGoalProgress
                        )
                        
                        VStack(alignment: .leading, spacing: 12)
                        {
                            HStack
                            {
                                Text("My Goals")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(themeBackgroundText)
                                
                                Spacer()
                                
                                Button
                                {
                                    newGoalText = ""
                                    newGoalReward = ""
                                    newGoalCurrentProgress = "0"
                                    newGoalTargetProgress = "10"
                                    showAddGoal = true
                                } label:
                                {
                                    Image(systemName: "plus.circle.fill")
                                        .foregroundColor(themeAccent)
                                        .font(.title2)
                                }
                            }
                            
                            if goals.isEmpty
                            {
                                VStack(spacing: 14)
                                {
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 34))
                                        .foregroundColor(themeAccent.opacity(0.8))
                                    
                                    Text("Start building momentum.")
                                        .font(.headline)
                                        .foregroundColor(themeBackgroundText)
                                    
                                    Text("Add your first goal to begin tracking consistency.")
                                        .font(.subheadline)
                                        .foregroundColor(themeSecondaryText)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 50)
                            }
                            else
                            {
                                ForEach($goals)
                                { $goal in
                                    GoalRow(
                                        goal: $goal,
                                        onCheckIn:
                                        {
                                            handleGoalCheckIn()
                                            addCheckInRecord(for: goal)
                                        },
                                        saveGoals: saveGoals,
                                        onDelete:
                                        {
                                            deleteGoal(goal)
                                        },
                                        onOpen:
                                        {
                                            selectedGoal = goal
                                        }
                                    )
                                }
                            }
                        }
                        
                        Spacer(minLength: 30)
                    }
                    .padding()
                }
                .simultaneousGesture(
                    TapGesture()
                        .onEnded
                        {
                            NotificationCenter.default.post(
                                name: NSNotification.Name("CloseGoalSliders"),
                                object: nil
                            )
                        }
                )
            }
            .onAppear
            {
                loadGoals()
                loadBadges()
                resetGoalsIfNewDay()
                checkForMissedStreak()
                loadCheckInHistory()
            }
            .sheet(isPresented: $showAddGoal)
            {
                AddGoalSheet(
                    newGoalText: $newGoalText,
                    goals: $goals,
                    newGoalReward: $newGoalReward,
                    newGoalCurrentProgress: $newGoalCurrentProgress,
                    newGoalTargetProgress: $newGoalTargetProgress,
                    saveGoals: saveGoals
                )
            }
            .sheet(item: $selectedGoal)
            { goal in
                GoalDetailView(goal: goal)
            }
        }
    }
    
    // Saves the goals array to UserDefaults as JSON data.
    func saveGoals()
    {
        if let encoded = try? JSONEncoder().encode(goals)
        {
            UserDefaults.standard.set(encoded, forKey: "goals")
        }
    }
    
    func deleteGoal(_ goal: Goal)
    {
        goals.removeAll
        {
            $0.id == goal.id
        }
        
        saveGoals()
    }
    
    // Loads saved goals from UserDefaults.
    func loadGoals()
    {
        if let data = UserDefaults.standard.data(forKey: "goals"),
           let decoded = try? JSONDecoder().decode([Goal].self, from: data)
        {
            goals = decoded
        }
    }
    
    // Saves check-in history to UserDefaults.
    func saveCheckInHistory()
    {
        if let encoded = try? JSONEncoder().encode(checkInHistory)
        {
            UserDefaults.standard.set(encoded, forKey: "checkInHistory")
        }
    }
    
    // Loads check-in history from UserDefaults.
    func loadCheckInHistory()
    {
        if let data = UserDefaults.standard.data(forKey: "checkInHistory"),
           let decoded = try? JSONDecoder().decode([CheckInRecord].self, from: data)
        {
            checkInHistory = decoded
        }
    }
    
    // Adds a record whenever a goal is checked in.
    func addCheckInRecord(for goal: Goal)
    {
        let today = DateFormatter.shortDate.string(from: Date())
        
        let newRecord = CheckInRecord(
            goalTitle: goal.title,
            goalIcon: goal.icon,
            dateString: today
        )
        
        checkInHistory.append(newRecord)
        saveCheckInHistory()
    }
    
    // Saves earned badges to UserDefaults.
    func saveBadges()
    {
        if let encoded = try? JSONEncoder().encode(earnedBadges)
        {
            UserDefaults.standard.set(encoded, forKey: "earnedBadges")
        }
    }
    
    // Loads earned badges from UserDefaults.
    func loadBadges()
    {
        if let data = UserDefaults.standard.data(forKey: "earnedBadges"),
           let decoded = try? JSONDecoder().decode([Badge].self, from: data)
        {
            earnedBadges = decoded
            recentBadge = earnedBadges.last
        }
    }
    
    // Resets daily goal check-ins when a new day begins.
    func resetGoalsIfNewDay()
    {
        let today = DateFormatter.shortDate.string(from: Date())
        
        if lastOpenedDate.isEmpty
        {
            lastOpenedDate = today
            return
        }
        
        if lastOpenedDate != today
        {
            for index in goals.indices
            {
                goals[index].isCheckedIn = false
                goals[index].hasCompletedToday = false
            }
            
            lastOpenedDate = today
            saveGoals()
        }
    }
    
    // Handles XP and streak updates after a goal check-in.
    func handleGoalCheckIn()
    {
        xp += 10
        updateStreak()
        checkForBadges()
    }
    
    // Updates the user's current streak.
    func updateStreak()
    {
        let today = DateFormatter.shortDate.string(from: Date())
        
        if lastCheckInDate == today
        {
            return
        }
        
        if lastCheckInDate.isEmpty
        {
            streak = 1
        }
        else if isYesterday(lastCheckInDate)
        {
            streak += 1
        }
        else
        {
            streak = 1
        }
        
        lastCheckInDate = today
    }
    
    // Resets the streak if the user missed a day.
    func checkForMissedStreak()
    {
        if lastCheckInDate.isEmpty
        {
            return
        }
        
        let today = DateFormatter.shortDate.string(from: Date())
        
        if lastCheckInDate == today
        {
            return
        }
        
        if !isYesterday(lastCheckInDate)
        {
            streak = 0
        }
    }
    
    // Checks whether a saved date was yesterday.
    func isYesterday(_ dateString: String) -> Bool
    {
        guard let savedDate = DateFormatter.shortDate.date(from: dateString)
        else
        {
            return false
        }
        
        let calendar = Calendar.current
        
        guard let yesterday = calendar.date(
            byAdding: .day,
            value: -1,
            to: Date()
        )
        else
        {
            return false
        }
        
        return calendar.isDate(savedDate, inSameDayAs: yesterday)
    }
    
    // Checks whether the user earned any new badges.
    func checkForBadges()
    {
        if xp >= 10 && !hasBadge(named: "First Check-In")
        {
            unlockBadge(
                title: "First Check-In",
                description: "Completed your first goal.",
                icon: "star.fill"
            )
        }
        
        if xp >= 100 && !hasBadge(named: "100 XP")
        {
            unlockBadge(
                title: "100 XP",
                description: "Reached 100 total XP.",
                icon: "bolt.fill"
            )
        }
        
        if streak >= 3 && !hasBadge(named: "3-Day Streak")
        {
            unlockBadge(
                title: "3-Day Streak",
                description: "Stayed consistent for 3 days.",
                icon: "flame.fill"
            )
        }
    }
    
    // Creates and stores a newly earned badge.
    func unlockBadge(
        title: String,
        description: String,
        icon: String
    )
    {
        let newBadge = Badge(
            title: title,
            description: description,
            icon: icon
        )
        
        earnedBadges.append(newBadge)
        recentBadge = newBadge
        saveBadges()
    }
    
    // Checks whether the user already owns a badge.
    func hasBadge(named title: String) -> Bool
    {
        return earnedBadges.contains
        {
            $0.title == title
        }
    }
}

// Sheet that lets the user create a new goal.
struct AddGoalSheet: View
{
    @Binding var newGoalText: String
    @Binding var goals: [Goal]
    
    @Binding var newGoalReward: String
    @Binding var newGoalCurrentProgress: String
    @Binding var newGoalTargetProgress: String
    
    @State private var selectedIcon = "target"
    
    let goalIcons = [
        "target",
        "book.fill",
        "dumbbell.fill",
        "heart.fill",
        "moon.fill",
        "briefcase.fill",
        "figure.run",
        "fork.knife"
    ]
    
    let iconColumns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var saveGoals: () -> Void
    
    @Environment(\.dismiss) var dismiss
    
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
    
    var themeBackgroundText: Color
    {
        return ThemeManager.backgroundText(for: currentTheme)
    }
    
    var themeCardText: Color
    {
        return ThemeManager.cardText(for: currentTheme)
    }
    
    var body: some View
    {
        ZStack
        {
            themeBackground
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20)
            {
                Text("New Goal")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(themeBackgroundText)
                
                VStack(alignment: .leading, spacing: 6)
                {
                    Text("Goal Title")
                        .font(.caption)
                        .foregroundColor(themeBackgroundText.opacity(0.55))
                    
                    TextField(
                        "Example: Lose 10 Pounds",
                        text: $newGoalText
                    )
                    .padding()
                    .background(themeCard)
                    .foregroundColor(themeCardText)
                    .cornerRadius(14)
                }
                
                VStack(alignment: .leading, spacing: 6)
                {
                    Text("Reward")
                        .font(.caption)
                        .foregroundColor(themeBackgroundText.opacity(0.55))
                    
                    TextField(
                        "Example: Vacation",
                        text: $newGoalReward
                    )
                    .padding()
                    .background(themeCard)
                    .foregroundColor(themeCardText)
                    .cornerRadius(14)
                }
                
                VStack(alignment: .leading, spacing: 6)
                {
                    Text("Current Progress")
                        .font(.caption)
                        .foregroundColor(themeBackgroundText.opacity(0.55))
                    
                    TextField(
                        "Example: 0",
                        text: $newGoalCurrentProgress
                    )
                    .keyboardType(.numberPad)
                    .padding()
                    .background(themeCard)
                    .foregroundColor(themeCardText)
                    .cornerRadius(14)
                }
                
                VStack(alignment: .leading, spacing: 6)
                {
                    Text("Target Progress")
                        .font(.caption)
                        .foregroundColor(themeBackgroundText.opacity(0.55))
                    
                    TextField(
                        "Example: 20",
                        text: $newGoalTargetProgress
                    )
                    .keyboardType(.numberPad)
                    .padding()
                    .background(themeCard)
                    .foregroundColor(themeCardText)
                    .cornerRadius(14)
                }
                
                Text("Choose Icon")
                    .font(.headline)
                    .foregroundColor(themeBackgroundText)
                
                LazyVGrid(columns: iconColumns, spacing: 12)
                {
                    ForEach(goalIcons, id: \.self)
                    { icon in
                        Button
                        {
                            selectedIcon = icon
                        } label:
                        {
                            Image(systemName: icon)
                                .font(.title2)
                                .foregroundColor(
                                    selectedIcon == icon
                                    ? .white
                                    : themeAccent
                                )
                                .frame(width: 52, height: 52)
                                .background(
                                    selectedIcon == icon
                                    ? themeAccent
                                    : themeCard
                                )
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(
                                            selectedIcon == icon
                                            ? themeAccent
                                            : Color.white.opacity(0.10),
                                            lineWidth: 2
                                        )
                                )
                        }
                    }
                }
                
                Button
                {
                    let trimmedGoal = newGoalText.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    )
                    
                    if !trimmedGoal.isEmpty
                    {
                        goals.append(
                            Goal(
                                title: trimmedGoal,
                                icon: selectedIcon,
                                currentProgress: Int(
                                    newGoalCurrentProgress
                                ) ?? 0,
                                targetProgress: Int(
                                    newGoalTargetProgress
                                ) ?? 10,
                                reward: newGoalReward.trimmingCharacters(
                                    in: .whitespacesAndNewlines
                                )
                            )
                        )
                        
                        saveGoals()
                        
                        newGoalText = ""
                        newGoalReward = ""
                        newGoalCurrentProgress = ""
                        newGoalTargetProgress = ""
                        selectedIcon = "target"
                        
                        dismiss()
                    }
                } label:
                {
                    Text("Add Goal")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(themeAccent)
                        .cornerRadius(14)
                }
                
                Spacer()
            }
            .padding()
        }
    }
}

// Shows the user's daily completion progress.
struct DailyProgressRing: View
{
    var progressMessage: String
    {
        if totalGoals == 0
        {
            return "Add a goal to begin."
        }
        
        if completedGoals == totalGoals
        {
            return "All goals complete."
        }
        
        if completedGoals == 0
        {
            return "Start with one check-in."
        }
        
        return "Keep the streak alive."
    }
    
    var completedGoals: Int
    var totalGoals: Int
    var progress: Double
    
    @AppStorage("selectedTheme") private var selectedTheme = AppTheme.core.rawValue
    
    var currentTheme: AppTheme
    {
        return AppTheme(rawValue: selectedTheme) ?? .core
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
    
    var themeCardText: Color
    {
        return ThemeManager.cardText(for: currentTheme)
    }
    
    var body: some View
    {
        HStack(spacing: 20)
        {
            ZStack
            {
                Circle()
                    .stroke(
                        Color.white.opacity(0.10),
                        lineWidth: 14
                    )
                    .frame(width: 110, height: 110)
                
                Circle()
                    .trim(from: 0.0, to: progress)
                    .stroke(
                        themeAccent,
                        style: StrokeStyle(
                            lineWidth: 14,
                            lineCap: .round
                        )
                    )
                    .frame(width: 110, height: 110)
                    .rotationEffect(.degrees(-90))
                    .animation(
                        .spring(
                            response: 0.35,
                            dampingFraction: 0.8
                        ),
                        value: progress
                    )
                
                VStack(spacing: 2)
                {
                    Text("\(Int(progress * 100))%")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(themeCardText)
                    
                    Text("\(completedGoals)/\(totalGoals)")
                        .font(.caption)
                        .foregroundColor(themeSecondaryText)
                }
            }
            
            VStack(alignment: .leading, spacing: 6)
            {
                Text("Today’s Progress")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(themeCardText)
                
                Text("\(completedGoals) of \(totalGoals) goals checked in")
                    .font(.subheadline)
                    .foregroundColor(themeSecondaryText)
                
                Text(progressMessage)
                    .font(.caption)
                    .foregroundColor(themeAccent)
                
                if completedGoals == totalGoals && totalGoals > 0
                {
                    Text("Daily Complete")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(themeAccent)
                        .cornerRadius(20)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(themeCard)
        .cornerRadius(20)
    }
}

#Preview
{
    ContentView()
}
