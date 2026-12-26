import Foundation
import SwiftData

@Model
final class Phrase {

    var text: String = ""
    var isSaved: Bool = false
    var usageCount: Int = 0
    var lastUsedAt: Date?

    init(text: String, isSaved: Bool = false) {
        self.text = text
        self.isSaved = isSaved
    }
}
