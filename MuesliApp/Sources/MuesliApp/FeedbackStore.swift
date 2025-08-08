import Foundation
import Combine

struct Feedback: Identifiable, Codable, Hashable {
    let id: UUID
    var message: String
    var email: String?
    var createdAt: Date
    init(id: UUID = UUID(), message: String, email: String? = nil, createdAt: Date = Date()) {
        self.id = id
        self.message = message
        self.email = email
        self.createdAt = createdAt
    }
}

final class FeedbackStore: ObservableObject {
    @Published private(set) var items: [Feedback] = []
    private let fm = FileManager.default
    private let dir: URL
    private let file: URL

    init() {
        let base = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
        let appDir = base.appendingPathComponent("MuesliApp", isDirectory: true)
        dir = appDir.appendingPathComponent("Feedback", isDirectory: true)
        file = dir.appendingPathComponent("feedback.json")
        if !fm.fileExists(atPath: dir.path) {
            try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        load()
    }

    func add(message: String, email: String?) {
        var list = items
        list.insert(Feedback(message: message, email: email), at: 0)
        items = list
        save()
    }

    private func load() {
        guard let data = try? Data(contentsOf: file) else { items = []; return }
        items = (try? JSONDecoder().decode([Feedback].self, from: data)) ?? []
    }

    private func save() {
        let data = try? JSONEncoder().encode(items)
        try? data?.write(to: file)
    }
}