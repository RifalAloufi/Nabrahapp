import Foundation
import Observation

@MainActor
@Observable
final class PhraseRepository {
    private(set) var phrases: [Phrase] = []
    private let fileURL: URL

    init(fileURL: URL = URL.applicationSupportDirectory.appending(path: "phrases.json")) {
        self.fileURL = fileURL
        load()
    }

    var saved: [Phrase] { phrases.filter(\.isSaved) }

    @discardableResult
    func add(_ text: String) throws -> Phrase? {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return nil }

        var updated = phrases
        let phrase: Phrase
        if let index = updated.firstIndex(where: { $0.text == clean }) {
            updated[index].isSaved = true
            phrase = updated[index]
        } else {
            phrase = Phrase(id: UUID().uuidString, text: clean, origin: .user, isSaved: true)
            updated.insert(phrase, at: 0)
        }
        try commit(updated)
        return phrase
    }

    func updateText(of id: Phrase.ID, to text: String) throws {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty, let index = phrases.firstIndex(where: { $0.id == id }) else { return }
        var updated = phrases
        updated[index].text = clean
        try commit(updated)
    }

    func removeFromSaved(_ id: Phrase.ID) throws {
        guard let index = phrases.firstIndex(where: { $0.id == id }) else { return }
        var updated = phrases
        updated[index].isSaved = false
        try commit(updated)
    }

    private func load() {
        var stored: [Phrase] = []
        if let data = try? Data(contentsOf: fileURL) {
            if let decoded = try? JSONDecoder().decode([Phrase].self, from: data) {
                stored = decoded
            } else {
                let backup = fileURL.appendingPathExtension("backup-\(UUID().uuidString)")
                try? FileManager.default.copyItem(at: fileURL, to: backup)
            }
        }
        let existing = Set(stored.map(\.id))
        phrases = stored + Phrase.seed.filter { !existing.contains($0.id) }
    }

    private func commit(_ updated: [Phrase]) throws {
        try FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try JSONEncoder().encode(updated).write(to: fileURL, options: .atomic)
        phrases = updated
    }
}
