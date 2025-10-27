import Foundation
import SwiftData

@Model
public final class SampleNote {
    public var id: UUID
    public var title: String
    public var content: String
    public var createdAt: Date
    public var modifiedAt: Date
    public var tags: [String]

    public init(
        title: String,
        content: String = "",
        tags: [String] = []
    ) {
        id = UUID()
        self.title = title
        self.content = content
        createdAt = Date()
        modifiedAt = Date()
        self.tags = tags
    }

    public func updateContent(title: String? = nil, content: String? = nil, tags: [String]? = nil) {
        if let title {
            self.title = title
        }
        if let content {
            self.content = content
        }
        if let tags {
            self.tags = tags
        }
        modifiedAt = Date()
    }
}
