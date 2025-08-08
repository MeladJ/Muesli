import Foundation
import Combine

final class NoteStore: ObservableObject {
    @Published private(set) var notes: [Note] = []
    private let fm = FileManager.default
    private let notesDirectory: URL

    init(notesDirectory: URL? = nil) {
        if let provided = notesDirectory {
            self.notesDirectory = provided
        } else {
            let base = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
            let appDir = base.appendingPathComponent("MuesliApp", isDirectory: true)
            self.notesDirectory = appDir.appendingPathComponent("Notes", isDirectory: true)
        }
        if !fm.fileExists(atPath: self.notesDirectory.path) {
            try? fm.createDirectory(at: self.notesDirectory, withIntermediateDirectories: true)
        }
        loadNotes()
    }

    func loadNotes() {
        guard let items = try? fm.contentsOfDirectory(at: notesDirectory, includingPropertiesForKeys: [.creationDateKey, .contentModificationDateKey], options: [.skipsHiddenFiles]) else { return }
        let mdFiles = items.filter { $0.pathExtension.lowercased() == "md" }
        var loaded: [Note] = []
        for url in mdFiles {
            let attrs = try? fm.attributesOfItem(atPath: url.path)
            let created = (attrs?[.creationDate] as? Date) ?? Date()
            let modified = (attrs?[.modificationDate] as? Date) ?? created
            let content = (try? String(contentsOf: url)) ?? ""
            let title = Self.extractTitle(from: content) ?? url.deletingPathExtension().lastPathComponent
            loaded.append(Note(title: title, content: content, url: url, createdAt: created, updatedAt: modified))
        }
        loaded.sort { $0.updatedAt > $1.updatedAt }
        notes = loaded
    }

    func createNote() -> Note {
        let baseTitle = "Untitled"
        let filename = uniqueFilename(for: baseTitle)
        let url = notesDirectory.appendingPathComponent(filename)
        let now = Date()
        let content = "# \(baseTitle)\n\n"
        try? content.write(to: url, atomically: true, encoding: .utf8)
        let note = Note(title: baseTitle, content: content, url: url, createdAt: now, updatedAt: now)
        notes.insert(note, at: 0)
        return note
    }

    func delete(_ note: Note) {
        try? fm.removeItem(at: note.url)
        notes.removeAll { $0.id == note.id }
    }

    func rename(_ note: Note, to newTitle: String) -> Note {
        let clean = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return note }
        let filename = uniqueFilename(for: clean)
        let newURL = notesDirectory.appendingPathComponent(filename)
        try? fm.moveItem(at: note.url, to: newURL)
        var updated = note
        updated.title = clean
        updated.url = newURL
        updated.updatedAt = Date()
        if let i = notes.firstIndex(where: { $0.id == note.id }) { notes[i] = updated }
        return updated
    }

    func updateContent(for note: Note, content: String) {
        try? content.write(to: note.url, atomically: true, encoding: .utf8)
        var updated = note
        updated.content = content
        updated.updatedAt = Date()
        if let i = notes.firstIndex(where: { $0.id == note.id }) { notes[i] = updated }
    }

    private func uniqueFilename(for title: String) -> String {
        let base = title.replacingOccurrences(of: "/", with: "-")
        var candidate = "\(base).md"
        var idx = 2
        while fm.fileExists(atPath: notesDirectory.appendingPathComponent(candidate).path) {
            candidate = "\(base) \(idx).md"
            idx += 1
        }
        return candidate
    }

    private static func extractTitle(from content: String) -> String? {
        if let firstLine = content.split(separator: "\n").first {
            let s = firstLine.trimmingCharacters(in: .whitespaces)
            if s.hasPrefix("# ") { return String(s.dropFirst(2)) }
        }
        return nil
    }
}