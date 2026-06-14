import SwiftUI
import SwiftData

struct HistoryLogView: View {
    let eventLogs: [EventLog]
    let modelContext: ModelContext
    
    var body: some View {
        if eventLogs.isEmpty {
            VStack(spacing: 8) {
                Image(systemName: "doc.text.fill")
                    .font(.largeTitle)
                    .foregroundColor(.secondary.opacity(0.6))
                Text("Historial vacío")
                    .font(.headline)
                    .foregroundColor(.secondary)
                Text("Aquí aparecerán tus recaídas y victorias registradas.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        } else {
            List {
                ForEach(eventLogs) { log in
                    HStack(spacing: 12) {
                        Image(systemName: log.eventType == .victory ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .foregroundColor(log.eventType == .victory ? BrandColors.primary : .red)
                            .font(.title2)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(log.eventType == .victory ? "Victoria (Antojo Evitado)" : "Recaída (Consumo)")
                                .fontWeight(.semibold)
                                .foregroundColor(BrandColors.onSurface)
                            
                            if !log.triggerContext.isEmpty {
                                Text("Detonante: \(log.triggerContext)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Text(log.timestamp, format: .dateTime.day().month().year().hour().minute().second())
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                    .listRowBackground(BrandColors.surface)
                }
                .onDelete(perform: deleteLogs)
            }
#if os(iOS)
            .listStyle(.insetGrouped)
#else
            .listStyle(.inset)
#endif
            .scrollContentBackground(.hidden)
        }
    }
    
    private func deleteLogs(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(eventLogs[index])
        }
    }
}
