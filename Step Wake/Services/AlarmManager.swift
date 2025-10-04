//
//  AlarmManager.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import Foundation
import UserNotifications
import AVFoundation
import Combine

@MainActor
class AlarmManager: ObservableObject {
    @Published var alarms: [Alarm] = []
    @Published var activeAlarm: Alarm?
    @Published var isAlarmActive = false
    @Published var timeRemaining: TimeInterval = 0
    
    private var alarmTimer: Timer?
    private var audioPlayer: AVAudioPlayer?
    private var notificationCenter = UNUserNotificationCenter.current()
    
    init() {
        loadAlarms()
        requestNotificationPermission()
    }
    
    func requestNotificationPermission() {
        notificationCenter.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification permission error: \(error)")
            }
        }
    }
    
    func addAlarm(_ alarm: Alarm) {
        alarms.append(alarm)
        saveAlarms()
        scheduleNotification(for: alarm)
    }
    
    func updateAlarm(_ alarm: Alarm) {
        if let index = alarms.firstIndex(where: { $0.id == alarm.id }) {
            alarms[index] = alarm
            saveAlarms()
            cancelNotification(for: alarm)
            if alarm.isEnabled {
                scheduleNotification(for: alarm)
            }
        }
    }
    
    func deleteAlarm(_ alarm: Alarm) {
        alarms.removeAll { $0.id == alarm.id }
        saveAlarms()
        cancelNotification(for: alarm)
    }
    
    func toggleAlarm(_ alarm: Alarm) {
        if let index = alarms.firstIndex(where: { $0.id == alarm.id }) {
            alarms[index].isEnabled.toggle()
            saveAlarms()
            
            if alarms[index].isEnabled {
                scheduleNotification(for: alarms[index])
            } else {
                cancelNotification(for: alarm)
            }
        }
    }
    
    private func scheduleNotification(for alarm: Alarm) {
        let content = UNMutableNotificationContent()
        content.title = "Step Wake Alarm"
        content.body = alarm.customMessage ?? "Time to wake up and walk!"
        content.sound = UNNotificationSound.default
        content.categoryIdentifier = "ALARM_CATEGORY"
        
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute], from: alarm.time)
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        let request = UNNotificationRequest(
            identifier: alarm.id.uuidString,
            content: content,
            trigger: trigger
        )
        
        notificationCenter.add(request) { error in
            if let error = error {
                print("Failed to schedule notification: \(error)")
            }
        }
    }
    
    private func cancelNotification(for alarm: Alarm) {
        notificationCenter.removePendingNotificationRequests(withIdentifiers: [alarm.id.uuidString])
    }
    
    func triggerAlarm(_ alarm: Alarm) {
        activeAlarm = alarm
        isAlarmActive = true
        timeRemaining = TimeInterval(alarm.difficulty.timeLimit * 60)
        
        playAlarmSound()
        startAlarmTimer()
    }
    
    func dismissAlarm() {
        isAlarmActive = false
        activeAlarm = nil
        timeRemaining = 0
        stopAlarmSound()
        alarmTimer?.invalidate()
        alarmTimer = nil
    }
    
    func snoozeAlarm() {
        guard let alarm = activeAlarm, alarm.snoozeEnabled else { return }
        
        dismissAlarm()
        
        // Schedule snooze alarm
        DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval(alarm.snoozeDuration * 60)) {
            self.triggerAlarm(alarm)
        }
    }
    
    private func playAlarmSound() {
        guard let alarm = activeAlarm else { return }
        
        let soundName: String
        switch alarm.sound {
        case .defaultSound:
            soundName = "alarm_default"
        case .gentle:
            soundName = "alarm_gentle"
        case .energetic:
            soundName = "alarm_energetic"
        case .nature:
            soundName = "alarm_nature"
        case .custom:
            soundName = "alarm_custom"
        }
        
        guard let url = Bundle.main.url(forResource: soundName, withExtension: "mp3") else {
            // Fallback to system sound
            AudioServicesPlaySystemSound(1005)
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = -1 // Loop indefinitely
            audioPlayer?.play()
        } catch {
            print("Failed to play alarm sound: \(error)")
            AudioServicesPlaySystemSound(1005)
        }
    }
    
    private func stopAlarmSound() {
        audioPlayer?.stop()
        audioPlayer = nil
    }
    
    private func startAlarmTimer() {
        alarmTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            Task { @MainActor in
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    // Time's up - force dismiss alarm
                    self.dismissAlarm()
                }
            }
        }
    }
    
    func getNextAlarm() -> Alarm? {
        let now = Date()
        let calendar = Calendar.current
        
        let todayAlarms = alarms.filter { alarm in
            guard alarm.isEnabled else { return false }
            let alarmTime = calendar.dateComponents([.hour, .minute], from: alarm.time)
            let nowTime = calendar.dateComponents([.hour, .minute], from: now)
            
            if alarmTime.hour! > nowTime.hour! || 
               (alarmTime.hour == nowTime.hour && alarmTime.minute! > nowTime.minute!) {
                return true
            }
            return false
        }.sorted { $0.time < $1.time }
        
        return todayAlarms.first
    }
    
    private func saveAlarms() {
        if let data = try? JSONEncoder().encode(alarms) {
            UserDefaults.standard.set(data, forKey: "SavedAlarms")
        }
    }
    
    private func loadAlarms() {
        if let data = UserDefaults.standard.data(forKey: "SavedAlarms"),
           let decodedAlarms = try? JSONDecoder().decode([Alarm].self, from: data) {
            alarms = decodedAlarms
        }
    }
}

