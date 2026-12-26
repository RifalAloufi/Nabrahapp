import AVFAudio
import Foundation

@MainActor
final class SpeechService {
    private let synthesizer = AVSpeechSynthesizer()
    private let store: SettingsStore
    private let library: SoundLibrary

    convenience init() {
        self.init(store: UserDefaultsSettingsStore(), library: FileSoundLibrary())
    }

    init(store: SettingsStore, library: SoundLibrary) {
        self.store = store
        self.library = library
    }

    @discardableResult
    func speak(_ text: String, settings: SoundSettings? = nil) -> Bool {
        let message = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !message.isEmpty else { return false }

        let preferences = settings
            ?? store.load(SoundSettings.self, forKey: SoundSettings.storageKey)
            ?? SoundSettings()
        let wanted: AVSpeechSynthesisVoiceGender =
            preferences.voice == .male ? .male : .female

        let arabic = AVSpeechSynthesisVoice.speechVoices()
            .filter { $0.language.hasPrefix("ar") }

        guard let voice = arabic.first(where: {
            $0.language == "ar-SA" && $0.gender == wanted
        }) ?? arabic.first(where: {
            $0.gender == wanted
        }) ?? AVSpeechSynthesisVoice(language: "ar-SA") ?? arabic.first else {
            return false
        }

        library.stop()
        synthesizer.stopSpeaking(at: .immediate)
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)

        let utterance = AVSpeechUtterance(string: message)
        utterance.voice = voice
        utterance.volume = Float(min(max(preferences.volume, 0), 1))
        let speed = Float(min(max(preferences.speechRate, 0), 1))
        utterance.rate = min(
            AVSpeechUtteranceMaximumSpeechRate,
            max(AVSpeechUtteranceMinimumSpeechRate,
                AVSpeechUtteranceDefaultSpeechRate + (speed - 0.5) * 0.3)
        )

        synthesizer.speak(utterance)
        return true
    }

    // The settings branch lists bundled sounds, but contains no audio assets.
    // Use spoken greetings as a fallback; a missing nonverbal sound is an error.
    func playAlert(_ sound: AlertSound, settings: SoundSettings) -> Bool {
        synthesizer.stopSpeaking(at: .immediate)
        if library.play(sound, volume: settings.volume) {
            return true
        }
        if !sound.isImported && (sound.id == "salam" || sound.id == "hala") {
            return speak(sound.title, settings: settings)
        }
        return false
    }
}
