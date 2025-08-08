import Foundation

struct Note: Identifiable, Hashable {
    let id: UUID
    var title: String
    var content: String
    var url: URL
    var createdAt: Date
    var updatedAt: Date

    init(id: UUID = UUID(), title: String, content: String, url: URL, createdAt: Date, updatedAt: Date) {
        self.id = id
        self.title = title
        self.content = content
        self.url = url
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}