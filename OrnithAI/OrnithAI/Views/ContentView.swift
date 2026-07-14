import Foundation
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var aiAssistantService: AIAssistantService
    @EnvironmentObject var calendarService: CalendarService
    @EnvironmentObject var memoryService: MemoryService
    @State private var selectedTab: Int = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Hem", systemImage: "house.fill")
                }
                .tag(0)
            
            AssistantView()
                .tabItem {
                    Label("Assistent", systemImage: "person.fill")
                }
                .tag(1)
            
            CalendarView()
                .tabItem {
                    Label("Kalender", systemImage: "calendar")
                }
                .tag(2)
            
            MemoryView()
                .tabItem {
                    Label("Minne", systemImage: "brain")
                }
                .tag(3)
            
            SettingsView()
                .tabItem {
                    Label("Inställningar", systemImage: "gear")
                }
                .tag(4)
        }
        .onAppear {
            aiAssistantService.checkProactiveSuggestions()
        }
    }
}
