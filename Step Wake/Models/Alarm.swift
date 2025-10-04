//
//  Alarm.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import Foundation
import UserNotifications

struct Alarm: Identifiable, Codable {
    let id = UUID()
    var time: Date
    var isEnabled: Bool
    var stepGoal: Int
    var sound: AlarmSound
    var vibration: Bool
    var snoozeEnabled: Bool
    var snoozeDuration: Int // in minutes
    var difficulty: AlarmDifficulty
    var customMessage: String?
    
    init(time: Date, stepGoal: Int = 100, sound: AlarmSound = .defaultSound, vibration: Bool = true, snoozeEnabled: Bool = true, snoozeDuration: Int = 5, difficulty: AlarmDifficulty = .medium) {
        self.time = time
        self.isEnabled = true
        self.stepGoal = stepGoal
        self.sound = sound
        self.vibration = vibration
        self.snoozeEnabled = snoozeEnabled
        self.snoozeDuration = snoozeDuration
        self.difficulty = difficulty
        self.customMessage = nil
    }
}

enum AlarmSound: String, CaseIterable, Codable {
    case defaultSound = "default"
    case gentle = "gentle"
    case energetic = "energetic"
    case nature = "nature"
    case custom = "custom"
    
    var displayName: String {
        switch self {
        case .defaultSound: return "Default"
        case .gentle: return "Gentle Wake"
        case .energetic: return "Energetic"
        case .nature: return "Nature Sounds"
        case .custom: return "Custom"
        }
    }
}

enum AlarmDifficulty: String, CaseIterable, Codable {
    case easy = "easy"
    case medium = "medium"
    case hard = "hard"
    case extreme = "extreme"
    
    var displayName: String {
        switch self {
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        case .extreme: return "Extreme"
        }
    }
    
    var stepMultiplier: Double {
        switch self {
        case .easy: return 0.5
        case .medium: return 1.0
        case .hard: return 1.5
        case .extreme: return 2.0
        }
    }
    
    var timeLimit: Int { // in minutes
        switch self {
        case .easy: return 30
        case .medium: return 20
        case .hard: return 15
        case .extreme: return 10
        }
    }
}

