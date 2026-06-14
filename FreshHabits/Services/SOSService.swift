import Foundation

// MARK: - SOS Network Service
class SOSService {
    static let shared = SOSService()
    private init() {}
    
    func fetchSOSChallenge(apiEndpoint: String, userId: String, habits: [Habit]) async throws -> (challenge: SOSChallenge, rawJSON: String) {
        guard let url = URL(string: apiEndpoint) else {
            throw URLError(.badURL)
        }
        
        let habitsPayload = habits.filter { $0.isActive }.map {
            HabitRequestSchema(id: $0.id, title: $0.title, category: $0.category)
        }
        
        let requestBody = ChallengeRequestSchema(
            userId: userId,
            habits: habitsPayload.isEmpty ? nil : habitsPayload
        )
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let encoder = JSONEncoder()
        request.httpBody = try encoder.encode(requestBody)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        var rawJSON = ""
        if let jsonString = String(data: data, encoding: .utf8) {
            if let jsonObject = try? JSONSerialization.jsonObject(with: data, options: []),
               let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
               let prettyString = String(data: prettyData, encoding: .utf8) {
                rawJSON = prettyString
            } else {
                rawJSON = jsonString
            }
        }
        
        if httpResponse.statusCode == 200 {
            let decodedChallenge = try JSONDecoder().decode(SOSChallenge.self, from: data)
            return (decodedChallenge, rawJSON)
        } else {
            throw URLError(.badServerResponse)
        }
    }
}
