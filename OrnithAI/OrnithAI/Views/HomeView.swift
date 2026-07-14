import Foundation
import SwiftUI

struct HomeView: View {
    @EnvironmentObject var aiAssistantService: AIAssistantService
    @EnvironmentObject var calendarService: CalendarService
    @EnvironmentObject var memoryService: MemoryService
    @State private var showingSuggestions = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    greetingCard
                    
                    if !aiAssistantService.proactiveSuggestions.isEmpty {
                        proactiveSuggestionsCard
                    }
                    
                    upcomingEventsCard
                    
                    quickActionsCard
                }
                .padding()
            }
            .navigationTitle("Ornith AI")
            .background(Color(.systemBackground))
        }
    }
    
    private var greetingCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading) {
                    Text(aiAssistantService.getGreeting())
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(aiAssistantService.getContextualMessage())
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "sparkles")
                    .font(.system(size: 40))
                    .foregroundStyle(.orange)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.secondarySystemBackground))
        )
    }
    
    private var proactiveSuggestionsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "lightbulb.fill")
                    .foregroundStyle(.orange)
                
                Text("Förslag")
                    .font(.headline)
                
                Spacer()
                
                Button("Visa alla") {
                    showingSuggestions = true
                }
                .font(.caption)
            }
            
            ForEach(aiAssistantService.proactiveSuggestions) { suggestion in
                SuggestionRow(suggestion: suggestion)
                    .padding(.vertical, 4)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.secondarySystemBackground))
        )
    }
    
    private var upcomingEventsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Dagens kalender")
                .font(.headline)
            
            if calendarService.todayEvents.isEmpty {
                Text("Inga händelser idag")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(Array(calendarService.todayEvents.prefix(3))) { event in
                    HStack(spacing: 12) {
                        VStack(alignment: .leading) {
                            Text(event.title)
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            Text(event.startTime.formatted(date: .omitted, time: .shortened))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                        
                        Text(event.isAllDay ? "Heldag" : "")
                            .font(.caption2)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.orange.opacity(0.2))
                            )
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.secondarySystemBackground))
        )
    }
    
    private var quickActionsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Snabbåtgärder")
                .font(.headline)
            
            HStack(spacing: 16) {
                QuickActionButton(icon: "text.badge.plus", title: "Notering")
                QuickActionButton(icon: "timer", title: "Timer")
                QuickActionButton(icon: "location.fill", title: "Navigera")
                QuickActionButton(icon: "phone.fill", title: "Ring")
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

struct SuggestionRow: View {
    let suggestion: ProactiveSuggestion
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: suggestion.icon)
                .font(.title2)
                .foregroundStyle(.orange)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(suggestion.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(suggestion.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.tertiarySystemBackground))
        )
    }
}

struct QuickActionButton: View {
    let icon: String
    let title: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .frame(width: 40, height: 40)
            
            Text(title)
                .font(.caption2)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.tertiarySystemBackground))
        )
    }
}
