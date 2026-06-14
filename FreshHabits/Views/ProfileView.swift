import SwiftUI
import SwiftData

struct ProfileView: View {
    let user: User
    let habits: [Habit]
    let modelContext: ModelContext
    @ObservedObject var viewModel: DashboardViewModel
    
    @Query private var eventLogs: [EventLog]
    
    @State private var showResetConfirmation = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Profile Avatar / Header
                VStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(BrandColors.primary)
                        .padding(.top, 16)
                    
                    Text("Mi Perfil")
                        .font(.system(.title, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(BrandColors.onSurface)
                }
                
                // Quit Details Section
                VStack(alignment: .leading, spacing: 16) {
                    Text("Detalles de tu Plan")
                        .font(.headline)
                        .foregroundColor(BrandColors.onSurface)
                        .padding(.horizontal)
                    
                    VStack(spacing: 0) {
                        // Quit Date
                        profileRow(
                            icon: "calendar",
                            color: BrandColors.primary,
                            title: "Fecha de Cese",
                            value: formatDate(user.quitDate)
                        )
                    }
                    .background(BrandColors.surface)
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.02), radius: 4, x: 0, y: 2)
                    .padding(.horizontal)
                }
                
                // Danger Zone / Reset Profile Section
                VStack(alignment: .leading, spacing: 16) {
                    Text("Zona de Peligro")
                        .font(.headline)
                        .foregroundColor(.red)
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Si deseas comenzar de nuevo tu viaje, puedes reiniciar tu perfil. Esto borrará todos tus datos guardados, incluyendo hábitos personalizados e historial de victorias.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.horizontal)
                            .padding(.top, 12)
                        
                        Button(action: { showResetConfirmation = true }) {
                            HStack {
                                Image(systemName: "trash.fill")
                                Text("Reiniciar Perfil")
                            }
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(14)
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 16)
                    }
                    .background(BrandColors.surface)
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.02), radius: 4, x: 0, y: 2)
                    .padding(.horizontal)
                }
                .padding(.top, 8)
                
                Spacer()
            }
        }
        .confirmationDialog(
            "¿Estás seguro de reiniciar tu perfil?",
            isPresented: $showResetConfirmation,
            titleVisibility: .visible
        ) {
            Button("Sí, Borrar Todo", role: .destructive) {
                resetProfile()
            }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Esta acción es irreversible y borrará tu progreso y hábitos.")
        }
    }
    
    private func profileRow(icon: String, color: Color, title: String, value: String) -> some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(color.opacity(0.1))
                    .frame(width: 40, height: 40)
                
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.headline)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(BrandColors.onSurface)
                
                Text(value)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "es_ES")
        return formatter.string(from: date)
    }
    
    private func resetProfile() {
        // Delete all habits
        for habit in habits {
            modelContext.delete(habit)
        }
        // Delete all event logs
        for log in eventLogs {
            modelContext.delete(log)
        }
        // Delete user
        modelContext.delete(user)
        
        // Reset ViewModel SOS-related states
        viewModel.challenge = nil
        viewModel.rawJSONResponse = ""
        viewModel.errorMessage = nil
    }
}
