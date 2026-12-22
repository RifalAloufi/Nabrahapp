import Foundation

@MainActor
final class AppContainer {
    let phrases: PhraseRepository
    let store: SettingsStore
    let library: SoundLibrary
    let speech: SpeechService

    init() {
        phrases = PhraseRepository()
        store = UserDefaultsSettingsStore()
        library = FileSoundLibrary()
        speech = SystemSpeechService()
    }

    func makeSettingsViewModel() -> SettingsViewModel {
        SettingsViewModel(
            sound: SoundSettingsViewModel(store: store, library: library, speech: speech),
            saved: SavedPhrasesViewModel(repository: phrases)
        )
    }
}
