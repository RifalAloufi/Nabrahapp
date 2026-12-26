import Foundation
import SwiftData

@MainActor
struct PhraseRepository {

    let context: ModelContext

    func toggleBookmark(for text: String) throws -> Bool {

        let cleanText = text.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !cleanText.isEmpty else { return false }

        let descriptor = FetchDescriptor<Phrase>(
            predicate: #Predicate<Phrase> {
                $0.text == cleanText
            }
        )

        if let phrase = try context.fetch(descriptor).first {

            phrase.isSaved.toggle()
            try context.save()

            return phrase.isSaved
        }

        let phrase = Phrase(
            text: cleanText,
            isSaved: true
        )

        context.insert(phrase)
        try context.save()

        return true
    }

    func fetchSaved() throws -> [Phrase] {
        try context.fetch(FetchDescriptor<Phrase>(
            predicate: #Predicate<Phrase> { $0.isSaved }
        ))
    }

    func updateText(of phrase: Phrase, to text: String) throws {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return }

        let descriptor = FetchDescriptor<Phrase>(
            predicate: #Predicate<Phrase> { $0.text == clean }
        )
        if try context.fetch(descriptor).contains(where: { $0 !== phrase }) {
            throw PhraseEditError.duplicate
        }

        let previous = phrase.text
        phrase.text = clean
        do {
            try context.save()
        } catch {
            phrase.text = previous
            throw error
        }
    }

    func removeFromSaved(_ phrase: Phrase) throws {
        let previous = phrase.isSaved
        phrase.isSaved = false
        do {
            try context.save()
        } catch {
            phrase.isSaved = previous
            throw error
        }
    }
}

private enum PhraseEditError: LocalizedError {
    case duplicate

    var errorDescription: String? {
        String(localized: "هذه العبارة موجودة بالفعل")
    }
}
