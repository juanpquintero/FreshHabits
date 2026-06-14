//
//  ContentView.swift
//  FreshHabits
//
//  Created by Juan Quintero on 1/06/26.
//

import SwiftUI
import SwiftData

// MARK: - Color Palette (from DESIGN.md)
// Globally accessible inside the FreshHabits target module
struct BrandColors {
    static let primary = Color(hex: "2EB67D")       // Mint green (progress, success)
    static let secondary = Color(hex: "36C5F0")     // Sky blue (calm, SOS button)
    static let tertiary = Color(hex: "ECB22E")      // Gold (gamification, badges)
    static let neutral = Color(hex: "F8FAFC")       // Off-white background
    static let surface = Color.white                // Card background
    static let onSurface = Color(hex: "0F172A")     // Slate text
}

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    
    // Global SwiftData Queries
    @Query private var users: [User]
    @Query(sort: \Habit.title) private var habits: [Habit]
    
    @State private var activeTab = 0
    @StateObject private var viewModel = DashboardViewModel()
    
    var currentUser: User? {
        users.first
    }
    
    var body: some View {
        if let user = currentUser {
            TabView(selection: $activeTab) {
                // Tab 0: S.O.S
                NavigationStack {
                    ZStack {
                        BrandColors.neutral.ignoresSafeArea()
                        SOSView(user: user, habits: habits, modelContext: modelContext, viewModel: viewModel)
                    }
                    .navigationTitle("S.O.S.")
#if os(iOS)
                    .navigationBarTitleDisplayMode(.inline)
#endif
                }
                .tabItem {
                    Label("S.O.S.", systemImage: "exclamationmark.bubble.fill")
                }
                .tag(0)
                
                // Tab 1: Progreso
                NavigationStack {
                    ZStack {
                        BrandColors.neutral.ignoresSafeArea()
                        ProgressDashboardView(user: user, modelContext: modelContext, viewModel: viewModel)
                    }
                    .navigationTitle("Progreso")
#if os(iOS)
                    .navigationBarTitleDisplayMode(.inline)
#endif
                }
                .tabItem {
                    Label("Progreso", systemImage: "chart.bar.fill")
                }
                .tag(1)
                
                // Tab 2: Hábitos
                NavigationStack {
                    ZStack {
                        BrandColors.neutral.ignoresSafeArea()
                        HabitManagerView(habits: habits, modelContext: modelContext)
                    }
                    .navigationTitle("Mis Hábitos")
#if os(iOS)
                    .navigationBarTitleDisplayMode(.inline)
#endif
                }
                .tabItem {
                    Label("Hábitos", systemImage: "list.bullet.circle.fill")
                }
                .tag(2)
                
                // Tab 3: Perfil
                NavigationStack {
                    ZStack {
                        BrandColors.neutral.ignoresSafeArea()
                        ProfileView(user: user, habits: habits, modelContext: modelContext, viewModel: viewModel)
                    }
                    .navigationTitle("Perfil")
#if os(iOS)
                    .navigationBarTitleDisplayMode(.inline)
#endif
                }
                .tabItem {
                    Label("Perfil", systemImage: "person.crop.circle.fill")
                }
                .tag(3)
            }
            .accentColor(BrandColors.secondary)
        } else {
            NavigationStack {
                ZStack {
                    BrandColors.neutral.ignoresSafeArea()
                    OnboardingView(modelContext: modelContext, habits: habits)
                }
                .navigationTitle("Bienvenido")
#if os(iOS)
                .navigationBarTitleDisplayMode(.inline)
#endif
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [User.self, Habit.self, EventLog.self], inMemory: true)
}
