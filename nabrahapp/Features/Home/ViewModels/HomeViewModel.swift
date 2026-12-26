import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {

    private let speechService = SpeechService()

    var message: String = ""
    var selectedTone: SpeechTone = .normal

    private(set) var isGeneratingSpeech = false

    func speakMessage() async -> Bool {

        let text = message.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !text.isEmpty,
              !isGeneratingSpeech else {
            return false
        }

        isGeneratingSpeech = true

        defer {
            isGeneratingSpeech = false
        }

        return speechService.speak(text)
    }

    func clearMessage() {
        message = ""
        selectedTone = .normal
    }

    func selectPhrase(_ phrase: Phrase) {
        guard message != phrase.text else { return }

        message = phrase.text
        selectedTone = .normal
    }
}
