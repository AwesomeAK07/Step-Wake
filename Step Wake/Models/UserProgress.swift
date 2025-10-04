//
//  UserProgress.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import Foundation

struct UserProgress: Codable {
    var totalAlarmsCompleted: Int
    var currentStreak: Int
    var longestStreak: Int
    var totalStepsWalked: Int
    var level: Int
    var experience: Int
    var achievements: [Achievement]
    var weeklyStats: [WeeklyStat]
    var lastAlarmDate: Date?
    
    init() {
        self.totalAlarmsCompleted = 0
        self.currentStreak = 0
        self.longestStreak = 0
        self.totalStepsWalked = 0
        self.level = 1
        self.experience = 0
        self.achievements = []
        self.weeklyStats = []
        self.lastAlarmDate = nil
    }
}

struct Achievement: Identifiable, Codable {
    let id = UUID()
    let type: AchievementType
    let title: String
    let description: String
    let icon: String
    var isUnlocked: Bool
    var unlockedDate: Date?
    let requirement: Int
    
    init(type: AchievementType, title: String, description: String, icon: String, requirement: Int) {
        self.type = type
        self.title = title
        self.description = description
        self.icon = icon
        self.isUnlocked = false
        self.unlockedDate = nil
        self.requirement = requirement
    }
}

enum AchievementType: String, CaseIterable, Codable {
    case firstAlarm = "first_alarm"
    case weekStreak = "week_streak"
    case monthStreak = "month_streak"
    case stepMaster = "step_master"
    case earlyBird = "early_bird"
    case nightOwl = "night_owl"
    case consistency = "consistency"
    case challenger = "challenger"
    
    static var allAchievements: [Achievement] {
        return [
            Achievement(type: .firstAlarm, title: "First Steps", description: "Complete your first alarm", icon: "star.fill", requirement: 1),
            Achievement(type: .weekStreak, title: "Week Warrior", description: "Maintain a 7-day streak", icon: "flame.fill", requirement: 7),
            Achievement(type: .monthStreak, title: "Month Master", description: "Maintain a 30-day streak", icon: "crown.fill", requirement: 30),
            Achievement(type: .stepMaster, title: "Step Master", description: "Walk 10,000 steps in a single alarm", icon: "figure.walk", requirement: 10000),
            Achievement(type: .earlyBird, title: "Early Bird", description: "Complete 10 alarms before 7 AM", icon: "sunrise.fill", requirement: 10),
            Achievement(type: .nightOwl, title: "Night Owl", description: "Complete 10 alarms after 10 PM", icon: "moon.fill", requirement: 10),
            Achievement(type: .consistency, title: "Consistency King", description: "Complete 50 alarms", icon: "checkmark.circle.fill", requirement: 50),
            Achievement(type: .challenger, title: "Challenger", description: "Complete 10 extreme difficulty alarms", icon: "bolt.fill", requirement: 10)
        ]
    }
}

struct WeeklyStat: Codable {
    let weekStart: Date
    var alarmsCompleted: Int
    var totalSteps: Int
    var averageWakeTime: Date?
    
    init(weekStart: Date) {
        self.weekStart = weekStart
        self.alarmsCompleted = 0
        self.totalSteps = 0
        self.averageWakeTime = nil
    }
}

struct AlarmSession: Codable {
    let id = UUID()
    let alarmId: UUID
    let startTime: Date
    var endTime: Date?
    var stepsCompleted: Int
    var isCompleted: Bool
    var completionTime: TimeInterval?
    var difficulty: AlarmDifficulty
    var stepGoal: Int
    
    init(alarmId: UUID, stepGoal: Int, difficulty: AlarmDifficulty) {
        self.alarmId = alarmId
        self.startTime = Date()
        self.endTime = nil
        self.stepsCompleted = 0
        self.isCompleted = false
        self.completionTime = nil
        self.difficulty = difficulty
        self.stepGoal = stepGoal
    }
}

