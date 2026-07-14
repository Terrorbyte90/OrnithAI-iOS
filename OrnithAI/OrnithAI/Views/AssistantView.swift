import Foundation
import SwiftUI

struct AssistantView: View {
    @EnvironmentObject var aiAssistantService: AIAssistantService
    @State private var userInput: String = ""
    @State private var showingNewChat = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button {
                    showingNewChat = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
                
                Spacer()
                
                Text("Ornith AI Assistent")
                    .font(.headline)
                
                Spacer()
                
                Button {
                    // Settings
                } label: {
                    Image(systemName: "gear")
                        .font(.title2)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            
            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        if aiAssistantService.conversationHistory.isEmpty {
                            Spacer()
                            
                            VStack(spacing: 16) {
                                Image(systemName: "brain.head.profile")
                                    .font(.system(size: 60))
                                    .foregroundStyle(.orange)
                                
                                Text("Hej! Jag är din AI-assistent.")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                Text("Jag kan hjälpa dig med:\n• Kalender och påminnelser\n• Personliga förslag\n• Mål och vanor\n• Snabba svar")
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                                
                                Spacer()
                            }
                            .padding()
                        } else {
                            ForEach(aiAssistantService.conversationHistory) { message in
                                ChatMessageView(message: message)
                            }
                            .id("lastMessage")
                        }
                    }
                    .padding()
                }
                .onChange(of: aiAssistantService.conversationHistory.count) { _ in
                    if let lastMessage = aiAssistantService.conversationHistory.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }
            
            // Input area
            HStack(spacing: 12) {
                TextField("Skriv ditt meddelande...", text: $userInput)
                    .textFieldStyle(.roundedBorder)
                    .disabled(aiAssistantService.isProcessing)
                
                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundStyle(userInput.isEmpty ? .secondary : .orange)
                }
                .disabled(userInput.isEmpty || aiAssistantService.isProcessing)
            }
            .padding()
            .background(Color(.systemBackground))
        }
        .background(Color(.systemBackground))
    }
    
    private func sendMessage() {
        guard !userInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        let input = userInput.trimmingCharacters(in: .whitespacesAndNewlines)
        userInput = ""
        
        Task {
            let _ = await aiAssistantService.processUserInput(input)
        }
    }
}

struct ChatMessageView: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.role == .user {
                Spacer()
                Text(message.content)
                    .padding()
                    .background(Color.orange)
                    .foregroundStyle(.white)
                    .cornerRadius(18)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            } else {
                Text(message.content)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Spacer()
            }
        }
        .padding(.vertical, 4)
    }
}
