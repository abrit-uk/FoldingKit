@testable import FoldingKitCore
import SwiftData
import XCTest

@MainActor
final class SampleNoteTests: XCTestCase {
    var modelContainer: ModelContainer!
    var modelContext: ModelContext!

    override func setUp() async throws {
        try await super.setUp()

        let schema = Schema([SampleNote.self])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
        modelContext = ModelContext(modelContainer)
    }

    override func tearDown() async throws {
        modelContainer = nil
        modelContext = nil
        try await super.tearDown()
    }

    func testNoteCreation() {
        let note = SampleNote(title: "Test Note", content: "Test Content", tags: ["tag1", "tag2"])

        XCTAssertNotNil(note.id)
        XCTAssertEqual(note.title, "Test Note")
        XCTAssertEqual(note.content, "Test Content")
        XCTAssertEqual(note.tags, ["tag1", "tag2"])
        XCTAssertNotNil(note.createdAt)
        XCTAssertNotNil(note.modifiedAt)
    }

    func testNoteInsertAndFetch() throws {
        let note = SampleNote(title: "Persisted Note", content: "Content", tags: [])
        modelContext.insert(note)

        let descriptor = FetchDescriptor<SampleNote>()
        let fetchedNotes = try modelContext.fetch(descriptor)

        XCTAssertEqual(fetchedNotes.count, 1)
        XCTAssertEqual(fetchedNotes.first?.title, "Persisted Note")
    }

    func testNoteUpdate() throws {
        let note = SampleNote(title: "Original Title", content: "Original Content")
        modelContext.insert(note)

        let originalModifiedAt = note.modifiedAt

        Thread.sleep(forTimeInterval: 0.1)

        note.updateContent(title: "Updated Title", content: "Updated Content")

        XCTAssertEqual(note.title, "Updated Title")
        XCTAssertEqual(note.content, "Updated Content")
        XCTAssertGreaterThan(note.modifiedAt, originalModifiedAt)
    }

    func testNoteUpdatePartial() throws {
        let note = SampleNote(title: "Title", content: "Content", tags: ["tag1"])
        modelContext.insert(note)

        note.updateContent(content: "New Content")

        XCTAssertEqual(note.title, "Title")
        XCTAssertEqual(note.content, "New Content")
        XCTAssertEqual(note.tags, ["tag1"])
    }

    func testNoteDeletion() throws {
        let note = SampleNote(title: "To Delete", content: "")
        modelContext.insert(note)

        var descriptor = FetchDescriptor<SampleNote>()
        var fetchedNotes = try modelContext.fetch(descriptor)
        XCTAssertEqual(fetchedNotes.count, 1)

        modelContext.delete(note)

        descriptor = FetchDescriptor<SampleNote>()
        fetchedNotes = try modelContext.fetch(descriptor)
        XCTAssertEqual(fetchedNotes.count, 0)
    }

    func testMultipleNotes() throws {
        let note1 = SampleNote(title: "Note 1", content: "Content 1")
        let note2 = SampleNote(title: "Note 2", content: "Content 2")
        let note3 = SampleNote(title: "Note 3", content: "Content 3")

        modelContext.insert(note1)
        modelContext.insert(note2)
        modelContext.insert(note3)

        let descriptor = FetchDescriptor<SampleNote>()
        let fetchedNotes = try modelContext.fetch(descriptor)

        XCTAssertEqual(fetchedNotes.count, 3)
    }

    func testNoteTags() {
        let note = SampleNote(title: "Tagged Note", content: "", tags: ["swift", "swiftui", "testing"])

        XCTAssertEqual(note.tags.count, 3)
        XCTAssertTrue(note.tags.contains("swift"))
        XCTAssertTrue(note.tags.contains("swiftui"))
        XCTAssertTrue(note.tags.contains("testing"))
    }

    func testNoteUpdateTags() {
        let note = SampleNote(title: "Note", content: "", tags: ["old"])

        note.updateContent(tags: ["new1", "new2"])

        XCTAssertEqual(note.tags, ["new1", "new2"])
    }
}
