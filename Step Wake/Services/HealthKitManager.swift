//
//  HealthKitManager.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import Foundation
import HealthKit
import CoreMotion
import Combine

@MainActor
class HealthKitManager: ObservableObject {
    private let healthStore = HKHealthStore()
    private let motionManager = CMMotionManager()
    
    @Published var isAuthorized = false
    @Published var currentSteps = 0
    @Published var isMotionDetected = false
    @Published var authorizationStatus: HKAuthorizationStatus = .notDetermined
    
    private var stepQuery: HKAnchoredObjectQuery?
    private var sessionStartTime: Date?
    private var baselineSteps: Int = 0
    
    init() {
        checkHealthKitAvailability()
    }
    
    private func checkHealthKitAvailability() {
        guard HKHealthStore.isHealthDataAvailable() else {
            print("HealthKit is not available on this device")
            return
        }
    }
    
    func requestAuthorization() async {
        let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
        let typesToRead: Set<HKObjectType> = [stepType]
        let typesToShare: Set<HKSampleType> = []
        
        do {
            try await healthStore.requestAuthorization(toShare: typesToShare, read: typesToRead)
            await checkAuthorizationStatus()
        } catch {
            print("Failed to request HealthKit authorization: \(error)")
        }
    }
    
    func checkAuthorizationStatus() async {
        let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
        let status = healthStore.authorizationStatus(for: stepType)
        
        await MainActor.run {
            self.authorizationStatus = status
            self.isAuthorized = status == .sharingAuthorized
        }
    }
    
    func startStepTracking() {
        guard isAuthorized else { return }
        
        // Get baseline steps before starting the session
        getCurrentStepCount { [weak self] steps in
            DispatchQueue.main.async {
                self?.baselineSteps = steps
                self?.sessionStartTime = Date()
            }
        }
        
        // Start motion detection
        startMotionDetection()
        
        // Start real-time step tracking
        startRealTimeStepTracking()
    }
    
    func stopStepTracking() {
        if let stepQuery = stepQuery { healthStore.stop(stepQuery) }
        stepQuery = nil
        stopMotionDetection()
    }
    
    private func getCurrentStepCount(completion: @escaping (Int) -> Void) {
        let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
        let calendar = Calendar.current
        let now = Date()
        let startOfDay = calendar.startOfDay(for: now)
        
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: now, options: .strictStartDate)
        
        let query = HKStatisticsQuery(quantityType: stepType, quantitySamplePredicate: predicate, options: .cumulativeSum) { _, result, error in
            guard let result = result, let sum = result.sumQuantity() else {
                completion(0)
                return
            }
            
            let steps = Int(sum.doubleValue(for: HKUnit.count()))
            completion(steps)
        }
        
        healthStore.execute(query)
    }
    
    private func startRealTimeStepTracking() {
        let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount)!
        let calendar = Calendar.current
        let now = Date()
        let startOfDay = calendar.startOfDay(for: now)
        
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: nil, options: .strictStartDate)
        
        stepQuery = HKAnchoredObjectQuery(
            type: stepType,
            predicate: predicate,
            anchor: nil,
            limit: HKObjectQueryNoLimit
        ) { [weak self] _, samples, _, _, _ in
            guard let self = self, let samples = samples else { return }
            
            let totalSteps = samples.compactMap { sample in
                (sample as? HKQuantitySample)?.quantity.doubleValue(for: HKUnit.count())
            }.reduce(0, +)
            
            DispatchQueue.main.async {
                let sessionSteps = max(0, Int(totalSteps) - self.baselineSteps)
                self.currentSteps = sessionSteps
            }
        }
        
        stepQuery?.updateHandler = { [weak self] _, samples, _, _, _ in
            guard let self = self, let samples = samples else { return }
            
            let totalSteps = samples.compactMap { sample in
                (sample as? HKQuantitySample)?.quantity.doubleValue(for: HKUnit.count())
            }.reduce(0, +)
            
            DispatchQueue.main.async {
                let sessionSteps = max(0, Int(totalSteps) - self.baselineSteps)
                self.currentSteps = sessionSteps
            }
        }
        
        healthStore.execute(stepQuery!)
    }
    
    private func startMotionDetection() {
        guard motionManager.isAccelerometerAvailable else { return }
        
        motionManager.accelerometerUpdateInterval = 0.1
        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, error in
            guard let data = data else { return }
            
            let acceleration = sqrt(pow(data.acceleration.x, 2) + pow(data.acceleration.y, 2) + pow(data.acceleration.z, 2))
            let isMoving = acceleration > 1.1 // Threshold for detecting movement
            
            DispatchQueue.main.async {
                self?.isMotionDetected = isMoving
            }
        }
    }
    
    private func stopMotionDetection() {
        motionManager.stopAccelerometerUpdates()
    }
    
    func validateStepCompletion(goal: Int) -> Bool {
        // Anti-cheat validation
        guard isMotionDetected else { return false }
        guard let startTime = sessionStartTime else { return false }
        
        let sessionDuration = Date().timeIntervalSince(startTime)
        let minimumTime = 30.0 // Minimum 30 seconds of activity
        
        return currentSteps >= goal && sessionDuration >= minimumTime
    }
    
    func getSessionSteps() -> Int {
        return currentSteps
    }
    
    func resetSession() {
        currentSteps = 0
        baselineSteps = 0
        sessionStartTime = nil
        isMotionDetected = false
    }
}
