import SwiftUI
import SwiftData

struct OnboardingView: View {
    let modelContext: ModelContext
    let habits: [Habit]
    
    @State private var inputQuitDate = Date()
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            VStack(spacing: 12) {
                Image(systemName: "leaf.fill")
                    .font(.system(size: 64))
                    .foregroundColor(BrandColors.primary)
                
                Text("Bienvenido a FreshHabits")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(BrandColors.onSurface)
                
                Text("Configura tu fecha de cese para comenzar tu camino libre de nicotina.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 24)
            
            VStack(spacing: 16) {
                // Section 1
                VStack(alignment: .leading, spacing: 8) {
                    Text("FECHA EN QUE DEJASTE LA NICOTINA")
                        .font(.system(.caption, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(.secondary)
                    
                    DatePicker("Día D", selection: $inputQuitDate, in: ...Date(), displayedComponents: [.date, .hourAndMinute])
                        .datePickerStyle(.compact)
                }
                .padding()
                .background(BrandColors.surface)
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.02), radius: 4, x: 0, y: 2)
            }
            .padding(.horizontal, 24)
            
            Button(action: createUserProfile) {
                Text("Comenzar camino")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(BrandColors.primary)
                    .cornerRadius(16)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 24)
            
            Spacer()
        }
    }
    
    private func createUserProfile() {
        let newUser = User(quitDate: inputQuitDate)
        modelContext.insert(newUser)
        
        // Seed default habits if they are not already present (case-insensitive check)
        let defaultHabits = [
            Habit(title: "Beber un vaso de agua fría lentamente", category: "Nutrición"),
            Habit(title: "Hacer 10 respiraciones profundas y lentas", category: "Mental"),
            Habit(title: "Caminar a paso rápido por 3 minutos", category: "Físico")
        ]
        for h in defaultHabits {
            if !habits.contains(where: { $0.title.lowercased() == h.title.lowercased() }) {
                modelContext.insert(h)
            }
        }
    }
}
