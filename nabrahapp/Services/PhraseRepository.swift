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
}
