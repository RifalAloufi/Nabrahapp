import Foundation
import Observation

@MainActor
@Observable
final class SavedPhrasesViewModel {
    var searchText = ""
    var openMenuID: Phrase.ID?
    var draft = ""
    private(set) var editing: Phrase?
    var errorMessage: String?

    private let repository: PhraseRepository

    init(repository: PhraseRepository) {
        self.repository = repository
    }

    var phrases: [Phrase] {
        let query = normalize(searchText)
        guard !query.isEmpty else { return repository.saved }
        return repository.saved.filter { normalize($0.text).contains(query) }
    }

    var canSave: Bool {
        !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func startEditing(_ phrase: Phrase) {
        openMenuID = nil
        draft = phrase.text
        editing = phrase
    }

    func cancelEditing() {
        editing = nil
    }

    func saveEditing() {
        guard let editing, canSave else { return }
        do {
            try repository.updateText(of: editing.id, to: draft)
            self.editing = nil
        } catch {
            errorMessage = "تعذر حفظ التعديل"
        }
    }

    func remove(_ phrase: Phrase) {
        openMenuID = nil
        do {
            try repository.removeFromSaved(phrase.id)
        } catch {
            errorMessage = "تعذرت إزالة العبارة"
        }
    }

    private func normalize(_ text: String) -> String {
        var result = text
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "ar"))
            .trimmingCharacters(in: .whitespacesAndNewlines)
        for (from, to) in [("أ", "ا"), ("إ", "ا"), ("آ", "ا"), ("ة", "ه"), ("ى", "ي")] {
            result = result.replacingOccurrences(of: from, with: to)
        }
        return result
    }
}
