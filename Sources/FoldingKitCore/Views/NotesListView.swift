import SwiftData
import SwiftUI

public struct NotesListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SampleNote.modifiedAt, order: .reverse) private var notes: [SampleNote]
    @State private var showingAddNote = false
    @State private var selectedNote: SampleNote?

    public init() {
        Debug.log("📋", "NotesListView initialized")
    }

    public var body: some View {
        Group {
            if notes.isEmpty {
                emptyStateView
            } else {
                notesList
            }
        }
        .navigationTitle("Notes")
        .onAppear {
            Debug.log("📋", "NotesListView appeared - note count: \(notes.count)")
            if !notes.isEmpty {
                Debug.log("📋", "Notes: \(notes.map(\.title))")
            }
        }
        #if os(macOS)
        .frame(minWidth: 400, minHeight: 300)
        #endif
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showingAddNote = true
                } label: {
                    Label("Add Note", systemImage: "plus")
                        .symbolEffect(.bounce, options: .nonRepeating)
                }
                .accessibilityIdentifier("add_note_button")
            }
        }
        .sheet(isPresented: $showingAddNote) {
            NoteEditorView(note: nil)
        }
        .sheet(item: $selectedNote) { note in
            NoteEditorView(note: note)
        }
    }

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "note.text")
                .font(.system(size: 64))
                .foregroundColor(.secondary)
                .symbolEffect(.pulse)

            Text("No Notes Yet")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Tap the + button to create your first note")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Button {
                showingAddNote = true
            } label: {
                Text("Create Note")
                    .font(.body)
                    .fontWeight(.medium)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            .accessibilityIdentifier("empty_state_create_note")
        }
        .padding()
    }

    private var notesList: some View {
        List {
            ForEach(notes) { note in
                NoteRowView(note: note)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedNote = note
                    }
            }
            .onDelete(perform: deleteNotes)
        }
        #if os(iOS)
        .listStyle(.insetGrouped)
        #endif
    }

    private func deleteNotes(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(notes[index])
        }
    }
}

struct NoteRowView: View {
    let note: SampleNote

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(note.title)
                .font(.headline)
                .lineLimit(1)

            if !note.content.isEmpty {
                Text(note.content)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }

            HStack {
                if !note.tags.isEmpty {
                    HStack(spacing: 4) {
                        ForEach(note.tags.prefix(3), id: \.self) { tag in
                            Text(tag)
                                .font(.caption)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.accentColor.opacity(0.2))
                                .cornerRadius(6)
                        }
                        if note.tags.count > 3 {
                            Text("+\(note.tags.count - 3)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }

                Spacer()

                Text(note.modifiedAt, style: .relative)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview("Notes List - Empty") {
    NotesListView()
        .modelContainer(for: SampleNote.self, inMemory: true)
}

#Preview("Notes List - With Notes") {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: SampleNote.self, configurations: config)
    let context = container.mainContext

    let note1 = SampleNote(
        title: "Meeting Notes",
        content: "Discussed project timeline and deliverables",
        tags: ["work", "important"]
    )
    let note2 = SampleNote(
        title: "Grocery List",
        content: "Milk, eggs, bread, coffee",
        tags: ["shopping"]
    )
    let note3 = SampleNote(
        title: "Ideas",
        content: "New app features to consider implementing next quarter",
        tags: ["brainstorm", "future"]
    )

    context.insert(note1)
    context.insert(note2)
    context.insert(note3)

    return NotesListView()
        .modelContainer(container)
}
