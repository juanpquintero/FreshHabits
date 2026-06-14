import SwiftUI
import SwiftData

struct HabitManagerView: View {
    let habits: [Habit]
    let modelContext: ModelContext
    
    @State private var inputHabitTitle = ""
    @State private var inputHabitCategory = "Mental"
    let habitCategories = ["Físico", "Mental", "Nutrición"]
    
    var body: some View {
        VStack(spacing: 16) {
            // Form Card to Add Habit
            VStack(spacing: 14) {
                Text("AGREGAR NUEVO HÁBITO")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                TextField("Título: Ej. Beber un vaso de agua", text: $inputHabitTitle)
                    .padding()
                    .background(BrandColors.neutral)
                    .cornerRadius(12)
                
                Picker("Categoría", selection: $inputHabitCategory) {
                    ForEach(habitCategories, id: \.self) { cat in
                        Text(cat).tag(cat)
                    }
                }
                .pickerStyle(.segmented)
                
                Button(action: addCustomHabit) {
                    Text("Agregar Hábito")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(BrandColors.primary)
                        .cornerRadius(12)
                }
                .disabled(inputHabitTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding()
            .background(BrandColors.surface)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.02), radius: 5, x: 0, y: 2)
            .padding([.horizontal, .top])
            
            // List of Habits
            if habits.isEmpty {
                Spacer()
                VStack(spacing: 8) {
                    Image(systemName: "heart.text.square.fill")
                        .font(.largeTitle)
                        .foregroundColor(.secondary.opacity(0.6))
                    Text("Sin hábitos registrados")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    Text("Los hábitos que registres se enviarán al botón S.O.S. para que Gemini te de retos personalizados.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 48)
                }
                Spacer()
            } else {
                List {
                    ForEach(habits) { habit in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(habit.title)
                                    .fontWeight(.medium)
                                    .foregroundColor(BrandColors.onSurface)
                                Text(habit.category)
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 2)
                                    .background(BrandColors.secondary)
                                    .cornerRadius(6)
                            }
                            Spacer()
                        }
                        .listRowBackground(BrandColors.surface)
                    }
                    .onDelete(perform: deleteHabits)
                }
#if os(iOS)
                .listStyle(.insetGrouped)
#else
                .listStyle(.inset)
#endif
                .scrollContentBackground(.hidden)
            }
        }
    }
    
    private func addCustomHabit() {
        let title = inputHabitTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { return }
        
        // Prevent duplicate habit additions (case-insensitive)
        if habits.contains(where: { $0.title.lowercased() == title.lowercased() }) {
            inputHabitTitle = ""
            return
        }
        
        let newHabit = Habit(title: title, category: inputHabitCategory)
        modelContext.insert(newHabit)
        
        inputHabitTitle = ""
    }
    
    private func deleteHabits(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(habits[index])
        }
    }
}
