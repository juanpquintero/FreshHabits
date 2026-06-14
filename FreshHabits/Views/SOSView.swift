import SwiftUI
import SwiftData

struct SOSView: View {
    let user: User
    let habits: [Habit]
    let modelContext: ModelContext
    @ObservedObject var viewModel: DashboardViewModel
    
    @Query(sort: \EventLog.timestamp, order: .reverse) private var eventLogs: [EventLog]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header text
                VStack(spacing: 8) {
                    Text("¿Sientes Ansiedad?")
                        .font(.system(.title2, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(BrandColors.onSurface)
                    
                    Text("Presiona para un reto rápido de desvío cognitivo")
                        .font(.system(.subheadline, design: .rounded))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .padding(.top, 24)
                
                // Giant S.O.S Button with Pulsing Animation
                ZStack {
                    if viewModel.isPulseActive && !viewModel.isLoading {
                        Circle()
                            .stroke(BrandColors.secondary.opacity(0.3), lineWidth: 4)
                            .scaleEffect(viewModel.isPulseActive ? 1.4 : 1.0)
                            .opacity(viewModel.isPulseActive ? 0.0 : 1.0)
                            .animation(
                                .easeInOut(duration: 2.0)
                                .repeatForever(autoreverses: false),
                                value: viewModel.isPulseActive
                            )
                            .frame(width: 160, height: 160)
                    }
                    
                    Button(action: {
                        Task {
                            await viewModel.triggerSOSChallenge(for: user, habits: habits, modelContext: modelContext)
                        }
                    }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [BrandColors.secondary, BrandColors.secondary.opacity(0.85)]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .shadow(color: BrandColors.secondary.opacity(0.3), radius: 10, x: 0, y: 5)
                            
                            if viewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .scaleEffect(1.6)
                            } else {
                                Text("S.O.S.")
                                    .font(.system(size: 36, weight: .black, design: .rounded))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .frame(width: 160, height: 160)
                    .disabled(viewModel.isLoading)
                }
                .padding(.vertical, 24)
                .onAppear {
                    viewModel.isPulseActive = true
                }
                
                // Error display
                if let errorMessage = viewModel.errorMessage {
                    Text("Error: \(errorMessage)")
                        .font(.system(.caption, design: .rounded))
                        .foregroundColor(.red)
                        .padding(.horizontal)
                        .multilineTextAlignment(.center)
                }
                
                // Display Challenge Card
                if let challenge = viewModel.challenge {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text(challenge.category.uppercased())
                                .font(.system(.caption, design: .rounded))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(BrandColors.tertiary)
                                .cornerRadius(9999)
                            
                            Spacer()
                            
                            Text("⏱ \(challenge.durationMinutes) min")
                                .font(.system(.subheadline, design: .rounded))
                                .fontWeight(.semibold)
                                .foregroundColor(BrandColors.onSurface.opacity(0.7))
                        }
                        
                        Text(challenge.title)
                            .font(.system(.title2, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundColor(BrandColors.onSurface)
                        
                        Text(challenge.description)
                            .font(.body)
                            .foregroundColor(BrandColors.onSurface.opacity(0.8))
                        
                        Divider()
                        
                        Text("Pasos del Reto:")
                            .font(.headline)
                        
                        ForEach(challenge.instructions, id: \.self) { step in
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                    .font(.headline)
                                    .foregroundColor(BrandColors.primary)
                                Text(step)
                                    .font(.subheadline)
                            }
                            .padding(.bottom, 2)
                        }
                    }
                    .padding(20)
                    .background(BrandColors.surface)
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
                    .padding(.horizontal)
                    .transition(.opacity)
                }
                
                // Collapsible raw JSON
                VStack(spacing: 8) {
                    Button(action: {
                        withAnimation { viewModel.showRawJSON.toggle() }
                    }) {
                        HStack {
                            Image(systemName: "curlybraces")
                            Text(viewModel.showRawJSON ? "Ocultar JSON Raw" : "Mostrar JSON de Respuesta")
                            Spacer()
                            Image(systemName: viewModel.showRawJSON ? "chevron.up" : "chevron.down")
                        }
                        .font(.caption)
                        .foregroundColor(BrandColors.secondary)
                        .padding()
                        .background(BrandColors.surface)
                        .cornerRadius(12)
                    }
                    
                    if viewModel.showRawJSON {
                        Text(viewModel.rawJSONResponse.isEmpty ? "{}" : viewModel.rawJSONResponse)
                            .font(.system(.caption, design: .monospaced))
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.black.opacity(0.05))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                
                // Link to HistoryLogView
                NavigationLink(destination: HistoryLogView(eventLogs: eventLogs, modelContext: modelContext)) {
                    HStack {
                        Image(systemName: "clock.fill")
                            .foregroundColor(BrandColors.primary)
                        Text("Ver Historial de Eventos")
                            .fontWeight(.semibold)
                            .foregroundColor(BrandColors.onSurface)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(BrandColors.surface)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.02), radius: 4, x: 0, y: 2)
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                HStack(spacing: 16) {
                    NavigationLink(destination: HistoryLogView(eventLogs: eventLogs, modelContext: modelContext)) {
                        Image(systemName: "clock.fill")
                            .foregroundColor(BrandColors.secondary)
                    }
                    
                    Button(action: { viewModel.showSettings = true }) {
                        Image(systemName: "gearshape.fill")
                            .foregroundColor(BrandColors.secondary)
                    }
                }
            }
        }
        .sheet(isPresented: $viewModel.showSettings) {
            NavigationStack {
                Form {
                    Section(header: Text("Endpoint de la API")) {
                        TextField("Host URL", text: $viewModel.apiEndpoint)
                            .disableAutocorrection(true)
#if os(iOS)
                            .textInputAutocapitalization(.none)
                            .keyboardType(.URL)
#endif
                        
                        Button("Reestablecer Localhost") {
                            viewModel.apiEndpoint = "http://127.0.0.1:8000/api/sos-challenge"
                        }
                    }
                }
                .navigationTitle("Configuración")
#if os(iOS)
                .navigationBarTitleDisplayMode(.inline)
#endif
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Listo") { viewModel.showSettings = false }
                    }
                }
            }
        }
    }
}
