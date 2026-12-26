import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {

    private let speechService: SpeechService

    init(speechService: SpeechService) {
        self.speechService = speechService
    }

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

        let text = phrase.text.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !text.isEmpty else { return }

        if message.isEmpty {
            message = text
        } else if message.last?.isWhitespace == true {
            message += text
        } else {
            message += " " + text
        }
    }
}
