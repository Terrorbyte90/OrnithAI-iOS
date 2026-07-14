import Foundation
import SwiftUI

@main
struct OrnithAIApp: App {
    @StateObject private var aiAssistantService = AIAssistantService()
    @StateObject private var calendarService = CalendarService()
    @StateObject private var memoryService = MemoryService()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(aiAssistantService)
                .environmentObject(calendarService)
                .environmentObject(memoryService)
                .preferredColorScheme(.dark)
        }
    }
}
