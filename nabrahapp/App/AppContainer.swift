import Foundation
import SwiftData

@MainActor
final class AppContainer {
    let store: SettingsStore
    let library: SoundLibrary
    let speech: SpeechService

    init() {
        let store = UserDefaultsSettingsStore()
        let library = FileSoundLibrary()

        self.store = store
        self.library = library
        self.speech = SpeechService(store: store, library: library)

        // Migrate preferences previously saved by the onboarding flow.
        if store.load(SoundSettings.self, forKey: SoundSettings.storageKey) == nil {
            let defaults = UserDefaults.standard
            var settings = SoundSettings()
            if let gender = defaults.string(forKey: "voice.gender"),
               let voice = VoiceGender(rawValue: gender) {
                settings.voice = voice
            }
            if let volume = defaults.object(forKey: "voice.volume") as? Double {
                settings.volume = min(max(volume, 0), 1)
            }
            if let speed = defaults.object(forKey: "voice.speed") as? Double {
                settings.speechRate = min(max(speed, 0), 1)
            }
            store.save(settings, forKey: SoundSettings.storageKey)
        }
    }

    func saveVoicePreferences(voice: VoiceGender, volume: Double, speed: Double) {
        var settings = store.load(SoundSettings.self, forKey: SoundSettings.storageKey)
            ?? SoundSettings()
        settings.voice = voice
        settings.volume = volume
        settings.speechRate = speed
        store.save(settings, forKey: SoundSettings.storageKey)
    }

    func previewVoice(voice: VoiceGender, volume: Double, speed: Double) -> Bool {
        var settings = SoundSettings()
        settings.voice = voice
        settings.volume = volume
        settings.speechRate = speed
        return speech.speak("السلام عليكم، كيف حالك؟", settings: settings)
    }

    func playSelectedAlert() -> Bool {
        let settings = store.load(SoundSettings.self, forKey: SoundSettings.storageKey)
            ?? SoundSettings()
        let sounds = AlertSound.builtIn + settings.importedSounds
        guard let sound = sounds.first(where: { $0.id == settings.selectedSoundID }) else {
            return false
        }
        return speech.playAlert(sound, settings: settings)
    }

    func makeSettingsViewModel(context: ModelContext) -> SettingsViewModel {
        SettingsViewModel(
            sound: SoundSettingsViewModel(store: store, library: library, speech: speech),
            saved: SavedPhrasesViewModel(repository: PhraseRepository(context: context))
        )
    }
}
