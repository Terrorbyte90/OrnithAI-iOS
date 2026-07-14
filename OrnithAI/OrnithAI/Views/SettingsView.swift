import Foundation
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var aiAssistantService: AIAssistantService
    @EnvironmentObject var calendarService: CalendarService
    @EnvironmentObject var memoryService: MemoryService
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @AppStorage("darkModeEnabled") private var darkModeEnabled = true
    @AppStorage("aiLanguage") private var aiLanguage = "sv"
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Generellt")) {
                    Toggle("Mörkt läge", isOn: $darkModeEnabled)
                    Toggle("Påminnelser", isOn: $notificationsEnabled)
                }
                
                Section(header: Text("AI-assistent")) {
                    Picker("Språk", selection: $aiLanguage) {
                        Text("Svenska").tag("sv")
                        Text("English").tag("en")
                        Text("Deutsch").tag("de")
                        Text("Français").tag("fr")
                    }
                }
                
                Section(header: Text("Om Ornith AI")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                    
                    HStack {
                        Text("Byggd med")
                        Spacer()
                        Text("SwiftUI + CoreML")
                            .foregroundStyle(.secondary)
                    }
                }
                
                Section(header: Text("Integritet")) {
                    Button("Rensa allt data") {
                        // Clear all data
                    }
                    .foregroundStyle(.red)
                }
            }
            .navigationTitle("Inställningar")
            .background(Color(.systemBackground))
        }
    }
}
