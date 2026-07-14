import Foundation
import SwiftUI

struct MemoryView: View {
    @EnvironmentObject var memoryService: MemoryService
    @State private var showingAddMemory = false
    @State private var searchQuery: String = ""
    @State private var selectedCategory: MemoryCategory?
    @State private var showingFilterMenu = false
    
    var filteredMemories: [UserMemory] {
        if selectedCategory != nil {
            return memoryService.memories.filter { $0.category == selectedCategory }
        } else if !searchQuery.isEmpty {
            return memoryService.searchMemories(query: searchQuery)
        } else {
            return memoryService.memories
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Sök minnen...", text: $searchQuery)
                }
                .padding(8)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(10)
                .padding()
                
                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        FilterButton(title: "Alla", icon: "list.bullet", isSelected: selectedCategory == nil) {
                            selectedCategory = nil
                        }
                        
                        ForEach(MemoryCategory.allCases, id: \.self) { category in
                            FilterButton(title: category.rawValue, icon: category.icon, isSelected: selectedCategory == category) {
                                selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Memories list
                if filteredMemories.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "brain.head.profile")
                            .font(.system(size: 50))
                            .foregroundStyle(.orange)
                        
                        Text("Inga minnen")
                            .font(.headline)
                        
                        Text("Lägg till dina första minnen")
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    Spacer()
                } else {
                    List(filteredMemories) { memory in
                        MemoryRow(memory: memory)
                    }
                }
                
                // Add memory button
                Button {
                    showingAddMemory = true
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        Text("Lägg till minne")
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(16)
                }
                .padding()
            }
            .navigationTitle("Minne")
            .background(Color(.systemBackground))
            .sheet(isPresented: $showingAddMemory) {
                AddMemoryView(onAdd: { memory in
                    memoryService.addMemory(memory)
                    showingAddMemory = false
                })
            }
        }
    }
}

struct FilterButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                Text(title)
            }
            .font(.subheadline)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isSelected ? Color.orange : Color(.secondarySystemBackground))
            .foregroundStyle(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
    }
}

struct MemoryRow: View {
    let memory: UserMemory
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: memory.category.icon)
                .font(.title2)
                .foregroundStyle(.orange)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(memory.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(memory.content)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            if memory.isFavorited {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.red)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}

struct AddMemoryView: View {
    let onAdd: (UserMemory) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var title: String = ""
    @State private var content: String = ""
    @State private var category: MemoryCategory = .preferences
    @State private var importance: ImportanceLevel = .medium
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Grundläggande")) {
                    TextField("Titel", text: $title)
                    TextEditor(text: $content)
                        .frame(minHeight: 100)
                }
                
                Section(header: Text("Kategori")) {
                    Picker("Kategori", selection: $category) {
                        ForEach(MemoryCategory.allCases, id: \.self) { cat in
                            Text(cat.rawValue).tag(cat)
                        }
                    }
                }
                
                Section(header: Text("Viktighetsgrad")) {
                    Picker("Viktighet", selection: $importance) {
                        ForEach(ImportanceLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                }
                
                Section {
                    Button("Spara") {
                        let memory = UserMemory(
                            title: title,
                            content: content,
                            category: category,
                            importance: importance
                        )
                        onAdd(memory)
                        dismiss()
                    }
                    .disabled(title.isEmpty || content.isEmpty)
                }
            }
            .navigationTitle("Nytt minne")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Avbryt") {
                        dismiss()
                    }
                }
            }
        }
    }
}
