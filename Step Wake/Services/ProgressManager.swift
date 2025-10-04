//
//  ProgressManager.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import Foundation
import Combine

@MainActor
class ProgressManager: ObservableObject {
    @Published var userProgress: UserProgress
    @Published var currentSession: AlarmSession?
    
    private let userDefaults = UserDefaults.standard
    
    init() {
        self.userProgress = Self.loadUserProgress()
    }
    
    func startAlarmSession(alarm: Alarm) {
        currentSession = AlarmSession(
            alarmId: alarm.id,
            stepGoal: alarm.stepGoal,
            difficulty: alarm.difficulty
        )
    }
    
    func updateSessionSteps(_ steps: Int) {
        currentSession?.stepsCompleted = steps
    }
    
    func completeAlarmSession() {
        guard let session = currentSession else { return }
        
        // Update session
        var completedSession = session
        completedSession.endTime = Date()
        completedSession.isCompleted = true
        completedSession.completionTime = completedSession.endTime?.timeIntervalSince(completedSession.startTime)
        
        // Update user progress
        userProgress.totalAlarmsCompleted += 1
        userProgress.totalStepsWalked += completedSession.stepsCompleted
        userProgress.lastAlarmDate = Date()
        
        // Update streak
        updateStreak()
        
        // Add experience points
        let experienceGained = calculateExperience(for: completedSession)
        userProgress.experience += experienceGained
        
        // Check for level up
        checkLevelUp()
        
        // Check for achievements
        checkAchievements()
        
        // Update weekly stats
        updateWeeklyStats(steps: completedSession.stepsCompleted)
        
        // Save progress
        saveUserProgress()
        
        // Clear current session
        currentSession = nil
    }
    
    func failAlarmSession() {
        // Reset streak if user fails
        userProgress.currentStreak = 0
        saveUserProgress()
        currentSession = nil
    }
    
    private func updateStreak() {
        let calendar = Calendar.current
        let today = Date()
        
        if let lastDate = userProgress.lastAlarmDate {
            let daysDifference = calendar.dateComponents([.day], from: lastDate, to: today).day ?? 0
            
            if daysDifference == 1 {
                // Consecutive day
                userProgress.currentStreak += 1
            } else if daysDifference > 1 {
                // Streak broken
                userProgress.currentStreak = 1
            }
            // If daysDifference == 0, it's the same day, don't change streak
        } else {
            // First alarm ever
            userProgress.currentStreak = 1
        }
        
        // Update longest streak
        if userProgress.currentStreak > userProgress.longestStreak {
            userProgress.longestStreak = userProgress.currentStreak
        }
    }
    
    private func calculateExperience(for session: AlarmSession) -> Int {
        var baseExp = 100
        
        // Difficulty multiplier
        switch session.difficulty {
        case .easy:
            baseExp = Int(Double(baseExp) * 0.7)
        case .medium:
            baseExp = Int(Double(baseExp) * 1.0)
        case .hard:
            baseExp = Int(Double(baseExp) * 1.3)
        case .extreme:
            baseExp = Int(Double(baseExp) * 1.5)
        }
        
        // Step goal completion bonus
        if session.stepsCompleted >= session.stepGoal {
            baseExp += 50
        }
        
        // Speed bonus
        if let completionTime = session.completionTime, completionTime < 300 { // Under 5 minutes
            baseExp += 25
        }
        
        return baseExp
    }
    
    private func checkLevelUp() {
        let requiredExp = userProgress.level * 1000
        if userProgress.experience >= requiredExp {
            userProgress.level += 1
            userProgress.experience -= requiredExp
        }
    }
    
    private func checkAchievements() {
        for i in 0..<userProgress.achievements.count {
            let achievement = userProgress.achievements[i]
            
            if !achievement.isUnlocked {
                var shouldUnlock = false
                
                switch achievement.type {
                case .firstAlarm:
                    shouldUnlock = userProgress.totalAlarmsCompleted >= achievement.requirement
                case .weekStreak, .monthStreak:
                    shouldUnlock = userProgress.currentStreak >= achievement.requirement
                case .stepMaster:
                    shouldUnlock = currentSession?.stepsCompleted ?? 0 >= achievement.requirement
                case .earlyBird:
                    // This would need additional tracking for early morning alarms
                    shouldUnlock = false // Placeholder
                case .nightOwl:
                    // This would need additional tracking for late night alarms
                    shouldUnlock = false // Placeholder
                case .consistency:
                    shouldUnlock = userProgress.totalAlarmsCompleted >= achievement.requirement
                case .challenger:
                    // This would need additional tracking for extreme difficulty completions
                    shouldUnlock = false // Placeholder
                }
                
                if shouldUnlock {
                    userProgress.achievements[i].isUnlocked = true
                    userProgress.achievements[i].unlockedDate = Date()
                }
            }
        }
    }
    
    private func updateWeeklyStats(steps: Int) {
        let calendar = Calendar.current
        let today = Date()
        let weekStart = calendar.dateInterval(of: .weekOfYear, for: today)?.start ?? today
        
        if let existingIndex = userProgress.weeklyStats.firstIndex(where: { 
            calendar.isDate($0.weekStart, inSameDayAs: weekStart) 
        }) {
            userProgress.weeklyStats[existingIndex].alarmsCompleted += 1
            userProgress.weeklyStats[existingIndex].totalSteps += steps
        } else {
            var newWeekStat = WeeklyStat(weekStart: weekStart)
            newWeekStat.alarmsCompleted = 1
            newWeekStat.totalSteps = steps
            userProgress.weeklyStats.append(newWeekStat)
        }
        
        // Keep only last 12 weeks
        if userProgress.weeklyStats.count > 12 {
            userProgress.weeklyStats = Array(userProgress.weeklyStats.suffix(12))
        }
    }
    
    func getUnlockedAchievements() -> [Achievement] {
        return userProgress.achievements.filter { $0.isUnlocked }
    }
    
    func getLockedAchievements() -> [Achievement] {
        return userProgress.achievements.filter { !$0.isUnlocked }
    }
    
    func getProgressToNextLevel() -> (current: Int, required: Int) {
        let requiredExp = userProgress.level * 1000
        return (userProgress.experience, requiredExp)
    }
    
    private func saveUserProgress() {
        if let data = try? JSONEncoder().encode(userProgress) {
            userDefaults.set(data, forKey: "UserProgress")
        }
    }
    
    private static func loadUserProgress() -> UserProgress {
        guard let data = UserDefaults.standard.data(forKey: "UserProgress"),
              let progress = try? JSONDecoder().decode(UserProgress.self, from: data) else {
            var newProgress = UserProgress()
            newProgress.achievements = AchievementType.allAchievements
            return newProgress
        }
        return progress
    }
    
    func resetProgress() {
        userProgress = UserProgress()
        userProgress.achievements = AchievementType.allAchievements
        saveUserProgress()
    }
}
