import Foundation
import Combine
import SwiftUI
import SwiftData

class DashboardViewModel: ObservableObject {
    // Timer properties
    @Published var currentTime = Date()
    private var timerCancellable: AnyCancellable?
    
    // UI & Action States
    @Published var isLoading = false
    @Published var challenge: SOSChallenge?
    @Published var rawJSONResponse = ""
    @Published var errorMessage: String?
    @Published var showRawJSON = false
    @Published var isPulseActive = true
    
    // Logging Modal States
    @Published var showRelapseAlert = false
    
    // Configuration Settings
    @Published var apiEndpoint = "http://127.0.0.1:8000/api/sos-challenge"
    @Published var showSettings = false
    
    init() {
        // Start the timer to tick every second to update statistics in real-time
        timerCancellable = Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] date in
                self?.currentTime = date
            }
    }
    
    // MARK: - Time Calculations
    func timeString(from quitDate: Date) -> String {
        let interval = max(0, currentTime.timeIntervalSince(quitDate))
        let days = Int(interval) / (24 * 3600)
        let hours = (Int(interval) % (24 * 3600)) / 3600
        
        return "\(days)d \(hours)h"
    }
    
    // MARK: - API Calls
    @MainActor
    func triggerSOSChallenge(for user: User, habits: [Habit], modelContext: ModelContext) async {
        guard let url = URL(string: apiEndpoint) else {
            self.errorMessage = "URL Inválida"
            return
        }
        
        isLoading = true
        errorMessage = nil
        challenge = nil
        rawJSONResponse = ""
        
        do {
            let result = try await SOSService.shared.fetchSOSChallenge(
                apiEndpoint: apiEndpoint,
                userId: user.id,
                habits: habits
            )
            
            withAnimation(.spring()) {
                self.challenge = result.challenge
                self.rawJSONResponse = result.rawJSON
                self.isLoading = false
            }
            
            // Auto log victory event
            let log = EventLog(eventType: .victory, triggerContext: "SOS Challenge: \(result.challenge.title)")
            modelContext.insert(log)
            
        } catch {
            withAnimation {
                self.errorMessage = error.localizedDescription
                self.isLoading = false
            }
        }
    }
    
    // MARK: - Actions
    func logRelapse(for user: User, modelContext: ModelContext) {
        // Reset user quit Date to current time
        user.quitDate = Date()
        
        // Log relapse event
        let log = EventLog(eventType: .relapse, triggerContext: "Estrés / Craving Agudo")
        modelContext.insert(log)
    }
}
