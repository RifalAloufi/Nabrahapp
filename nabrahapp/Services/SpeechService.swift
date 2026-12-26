import AVFAudio
import Foundation

@MainActor
final class SpeechService {

    private let synthesizer = AVSpeechSynthesizer()

    func speak(_ text: String) -> Bool {

        let message = text.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !message.isEmpty else { return false }

        guard let voice = AVSpeechSynthesisVoice(language: "ar-SA")
            ?? AVSpeechSynthesisVoice.speechVoices().first(where: {
                $0.language.hasPrefix("ar")
            })
        else {
            return false
        }

        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }

        let utterance = AVSpeechUtterance(string: message)

        utterance.voice = voice
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate

        synthesizer.speak(utterance)

        return true
    }
}
