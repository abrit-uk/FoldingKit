import SwiftData
import SwiftUI

public struct NoteEditorView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let note: SampleNote?

    @State private var title: String
    @State private var content: String
    @State private var tagsText: String

    public init(note: SampleNote?) {
        self.note = note
        _title = State(initialValue: note?.title ?? "")
        _content = State(initialValue: note?.content ?? "")
        _tagsText = State(initialValue: note?.tags.joined(separator: ", ") ?? "")
    }

    private var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
    }

    public var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: "note.text")
                    .font(.title2)
                    .foregroundColor(.accentColor)
                Text(note == nil ? "New Note" : "Edit Note")
                    .font(.headline)
                Spacer()
                Button("Cancel") {
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)
                Button("Save") {
                    saveNote()
                }
                .keyboardShortcut(.defaultAction)
                .disabled(!isValid)
                .buttonStyle(.borderedProminent)
            }
            .padding()
            #if os(macOS)
                .background(Color(nsColor: .controlBackgroundColor))
            #else
                .background(Color(.systemGray6))
            #endif

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Title")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        TextField("Enter title", text: $title)
                            .textFieldStyle(.roundedBorder)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Content")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        TextEditor(text: $content)
                            .frame(minHeight: 200)
                            .padding(8)
                        #if os(macOS)
                            .background(Color(nsColor: .textBackgroundColor))
                        #else
                            .background(Color(.systemBackground))
                        #endif
                            .cornerRadius(6)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
                            )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tags (optional)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        TextField("Separate with commas", text: $tagsText)
                            .textFieldStyle(.roundedBorder)
                        Text("Tags help organize your notes")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(24)
            }
        }
        #if os(macOS)
        .frame(minWidth: 600, minHeight: 500)
        #else
        .frame(minWidth: 300, minHeight: 400)
        #endif
    }

    private var parsedTags: [String] {
        tagsText
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
    }

    private func saveNote() {
        Debug.log("📝", "Save button tapped")
        let trimmedTitle = title.trimmingCharacters(in: .whitespaces)
        let trimmedContent = content.trimmingCharacters(in: .whitespaces)

        Debug.log("📝", "Title: '\(trimmedTitle)'")
        Debug.log("📝", "Content: '\(trimmedContent)'")
        Debug.log("📝", "Tags: \(parsedTags)")

        if let existingNote = note {
            Debug.log("📝", "Updating existing note: \(existingNote.id)")
            existingNote.updateContent(
                title: trimmedTitle,
                content: trimmedContent,
                tags: parsedTags
            )
        } else {
            Debug.log("📝", "Creating new note")
            let newNote = SampleNote(
                title: trimmedTitle,
                content: trimmedContent,
                tags: parsedTags
            )
            Debug.log("📝", "Note created with ID: \(newNote.id)")
            modelContext.insert(newNote)
            Debug.log("📝", "Note inserted into context")
        }

        do {
            try modelContext.save()
            Debug.log("✅", "Note saved successfully")
            dismiss()
        } catch {
            Debug.log("❌", "Error saving note: \(error)")
            Debug.log("❌", "Error details: \(error.localizedDescription)")
        }
    }
}

#Preview("Note Editor - New Note") {
    NoteEditorView(note: nil)
        .modelContainer(for: SampleNote.self, inMemory: true)
}

#Preview("Note Editor - Edit Note") {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: SampleNote.self, configurations: config)
    let context = container.mainContext

    let note = SampleNote(
        title: "Sample Note",
        content: "This is a sample note with some content to show the editor.",
        tags: ["sample", "demo"]
    )
    context.insert(note)

    return NoteEditorView(note: note)
        .modelContainer(container)
}
