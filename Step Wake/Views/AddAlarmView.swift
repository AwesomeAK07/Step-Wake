//
//  AddAlarmView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI

struct AddAlarmView: View {
    @ObservedObject var alarmManager: AlarmManager
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedTime = Date()
    @State private var stepGoal = 100
    @State private var selectedSound = AlarmSound.defaultSound
    @State private var vibrationEnabled = true
    @State private var snoozeEnabled = true
    @State private var snoozeDuration = 5
    @State private var selectedDifficulty = AlarmDifficulty.medium
    @State private var customMessage = ""
    
    private let stepGoalOptions = [50, 100, 150, 200, 250, 300, 400, 500]
    private let snoozeOptions = [5, 10, 15, 20, 30]
    
    var body: some View {
        NavigationView {
            Form {
                Section("Time") {
                    DatePicker("Alarm Time", selection: $selectedTime, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                }
                
                Section("Step Goal") {
                    Picker("Steps Required", selection: $stepGoal) {
                        ForEach(stepGoalOptions, id: \.self) { steps in
                            Text("\(steps) steps").tag(steps)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Text("Difficulty: \(selectedDifficulty.displayName)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Section("Difficulty") {
                    Picker("Difficulty", selection: $selectedDifficulty) {
                        ForEach(AlarmDifficulty.allCases, id: \.self) { difficulty in
                            VStack(alignment: .leading) {
                                Text(difficulty.displayName)
                                Text("\(Int(Double(stepGoal) * difficulty.stepMultiplier)) steps • \(difficulty.timeLimit) min limit")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .tag(difficulty)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                Section("Sound & Vibration") {
                    Picker("Alarm Sound", selection: $selectedSound) {
                        ForEach(AlarmSound.allCases, id: \.self) { sound in
                            Text(sound.displayName).tag(sound)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Toggle("Vibration", isOn: $vibrationEnabled)
                }
                
                Section("Snooze") {
                    Toggle("Enable Snooze", isOn: $snoozeEnabled)
                    
                    if snoozeEnabled {
                        Picker("Snooze Duration", selection: $snoozeDuration) {
                            ForEach(snoozeOptions, id: \.self) { duration in
                                Text("\(duration) minutes").tag(duration)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                }
                
                Section("Custom Message") {
                    TextField("Optional wake-up message", text: $customMessage, axis: .vertical)
                        .lineLimit(2...4)
                }
            }
            .navigationTitle("New Alarm")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let newAlarm = Alarm(
                            time: selectedTime,
                            stepGoal: Int(Double(stepGoal) * selectedDifficulty.stepMultiplier),
                            sound: selectedSound,
                            vibration: vibrationEnabled,
                            snoozeEnabled: snoozeEnabled,
                            snoozeDuration: snoozeDuration,
                            difficulty: selectedDifficulty
                        )
                        
                        if !customMessage.isEmpty {
                            var alarmWithMessage = newAlarm
                            alarmWithMessage.customMessage = customMessage
                            alarmManager.addAlarm(alarmWithMessage)
                        } else {
                            alarmManager.addAlarm(newAlarm)
                        }
                        
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

struct EditAlarmView: View {
    let alarm: Alarm
    @ObservedObject var alarmManager: AlarmManager
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedTime: Date
    @State private var stepGoal: Int
    @State private var selectedSound: AlarmSound
    @State private var vibrationEnabled: Bool
    @State private var snoozeEnabled: Bool
    @State private var snoozeDuration: Int
    @State private var selectedDifficulty: AlarmDifficulty
    @State private var customMessage: String
    
    private let stepGoalOptions = [50, 100, 150, 200, 250, 300, 400, 500]
    private let snoozeOptions = [5, 10, 15, 20, 30]
    
    init(alarm: Alarm, alarmManager: AlarmManager) {
        self.alarm = alarm
        self.alarmManager = alarmManager
        
        _selectedTime = State(initialValue: alarm.time)
        _stepGoal = State(initialValue: alarm.stepGoal)
        _selectedSound = State(initialValue: alarm.sound)
        _vibrationEnabled = State(initialValue: alarm.vibration)
        _snoozeEnabled = State(initialValue: alarm.snoozeEnabled)
        _snoozeDuration = State(initialValue: alarm.snoozeDuration)
        _selectedDifficulty = State(initialValue: alarm.difficulty)
        _customMessage = State(initialValue: alarm.customMessage ?? "")
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Time") {
                    DatePicker("Alarm Time", selection: $selectedTime, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                }
                
                Section("Step Goal") {
                    Picker("Steps Required", selection: $stepGoal) {
                        ForEach(stepGoalOptions, id: \.self) { steps in
                            Text("\(steps) steps").tag(steps)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Text("Difficulty: \(selectedDifficulty.displayName)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Section("Difficulty") {
                    Picker("Difficulty", selection: $selectedDifficulty) {
                        ForEach(AlarmDifficulty.allCases, id: \.self) { difficulty in
                            VStack(alignment: .leading) {
                                Text(difficulty.displayName)
                                Text("\(Int(Double(stepGoal) * difficulty.stepMultiplier)) steps • \(difficulty.timeLimit) min limit")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .tag(difficulty)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                Section("Sound & Vibration") {
                    Picker("Alarm Sound", selection: $selectedSound) {
                        ForEach(AlarmSound.allCases, id: \.self) { sound in
                            Text(sound.displayName).tag(sound)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Toggle("Vibration", isOn: $vibrationEnabled)
                }
                
                Section("Snooze") {
                    Toggle("Enable Snooze", isOn: $snoozeEnabled)
                    
                    if snoozeEnabled {
                        Picker("Snooze Duration", selection: $snoozeDuration) {
                            ForEach(snoozeOptions, id: \.self) { duration in
                                Text("\(duration) minutes").tag(duration)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                }
                
                Section("Custom Message") {
                    TextField("Optional wake-up message", text: $customMessage, axis: .vertical)
                        .lineLimit(2...4)
                }
            }
            .navigationTitle("Edit Alarm")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        var updatedAlarm = alarm
                        updatedAlarm.time = selectedTime
                        updatedAlarm.stepGoal = Int(Double(stepGoal) * selectedDifficulty.stepMultiplier)
                        updatedAlarm.sound = selectedSound
                        updatedAlarm.vibration = vibrationEnabled
                        updatedAlarm.snoozeEnabled = snoozeEnabled
                        updatedAlarm.snoozeDuration = snoozeDuration
                        updatedAlarm.difficulty = selectedDifficulty
                        updatedAlarm.customMessage = customMessage.isEmpty ? nil : customMessage
                        
                        alarmManager.updateAlarm(updatedAlarm)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    AddAlarmView(alarmManager: AlarmManager())
}
