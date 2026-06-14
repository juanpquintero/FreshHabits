import SwiftUI
import SwiftData

struct ProgressDashboardView: View {
    let user: User
    let modelContext: ModelContext
    @ObservedObject var viewModel: DashboardViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Real-time Clean Timer Card
                VStack(spacing: 8) {
                    Text("TIEMPO SIN NICOTINA")
                        .font(.system(.caption, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(BrandColors.primary)
                        .tracking(1.5)
                    
                    Text(viewModel.timeString(from: user.quitDate))
                        .font(.system(size: 28, weight: .black, design: .monospaced))
                        .foregroundColor(BrandColors.onSurface)
                        .multilineTextAlignment(.center)
                        .padding(.vertical, 8)
                }
                .padding(20)
                .frame(maxWidth: .infinity)
                .background(BrandColors.surface)
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 3)
                .padding(.horizontal)
                .padding(.top, 16)
                
                // Quick Action Buttons (Relapse logging only)
                VStack(spacing: 12) {
                    Text("Acciones Rápidas")
                        .font(.headline)
                        .foregroundColor(BrandColors.onSurface)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    
                    // Log Relapse
                    Button(action: { viewModel.showRelapseAlert.toggle() }) {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                            Text("Tuve Recaída")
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
                }
                .padding(.vertical, 8)
                
                Spacer()
            }
        }
        .alert("¿Registrar Recaída?", isPresented: $viewModel.showRelapseAlert) {
            Button("Cancelar", role: .cancel) { }
            Button("Confirmar", role: .destructive) {
                viewModel.logRelapse(for: user, modelContext: modelContext)
            }
        } message: {
            Text("Esto registrará el evento de recaída y reiniciará tu cronómetro del tiempo sin nicotina al momento actual.")
        }
    }
}
