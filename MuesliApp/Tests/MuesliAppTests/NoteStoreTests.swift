import XCTest
@testable import MuesliApp

final class NoteStoreTests: XCTestCase {
    private func tempDir() -> URL {
        let url = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(UUID().uuidString, isDirectory: true)
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    func testCreateLoadsAndDeleteNote() throws {
        let dir = tempDir()
        let notesDir = dir.appendingPathComponent("Notes", isDirectory: true)
        let store = NoteStore(notesDirectory: notesDir)
        XCTAssertEqual(store.notes.count, 0)
        let note = store.createNote()
        XCTAssertEqual(store.notes.count, 1)
        XCTAssertTrue(FileManager.default.fileExists(atPath: note.url.path))
        store.loadNotes()
        XCTAssertEqual(store.notes.count, 1)
        store.delete(note)
        XCTAssertEqual(store.notes.count, 0)
        XCTAssertFalse(FileManager.default.fileExists(atPath: note.url.path))
    }

    func testRenameAndUpdateContent() throws {
        let dir = tempDir()
        let notesDir = dir.appendingPathComponent("Notes", isDirectory: true)
        let store = NoteStore(notesDirectory: notesDir)
        let note = store.createNote()
        let renamed = store.rename(note, to: "My Title")
        XCTAssertEqual(renamed.title, "My Title")
        XCTAssertTrue(renamed.url.lastPathComponent.hasPrefix("My Title"))
        store.updateContent(for: renamed, content: "# My Title\n\nHello")
        XCTAssertEqual(store.notes.first?.content, "# My Title\n\nHello")
        let disk = try String(contentsOf: renamed.url)
        XCTAssertEqual(disk, "# My Title\n\nHello")
    }
}