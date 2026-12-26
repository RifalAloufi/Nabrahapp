import Foundation
import Observation

@MainActor
@Observable
final class SoundSettingsViewModel {
    var isSoundListExpanded = false
    var isVolumeExpanded = false
    var isImporterPresented = false
    var errorMessage: String?

    private var settings: SoundSettings {
        didSet { store.save(settings, forKey: SoundSettings.storageKey) }
    }

    private let store: SettingsStore
    private let library: SoundLibrary
    private let speech: SpeechService

    init(store: SettingsStore, library: SoundLibrary, speech: SpeechService) {
        self.store = store
        self.library = library
        self.speech = speech
        settings = store.load(SoundSettings.self, forKey: SoundSettings.storageKey) ?? SoundSettings()
    }

    var sounds: [AlertSound] { AlertSound.builtIn + settings.importedSounds }
    var selectedSoundID: String { settings.selectedSoundID }
    var selectedVoice: VoiceGender { settings.voice }

    var volume: Double {
        get { settings.volume }
        set { settings.volume = min(max(newValue, 0), 1) }
    }

    var speechRate: Double {
        get { settings.speechRate }
        set { settings.speechRate = min(max(newValue, 0), 1) }
    }

    var volumeText: String {
        let percent = Int((volume * 100).rounded())
            .formatted(.number.locale(Locale(identifier: "ar_SA@numbers=arab")))
        return "ارتفاع الصوت: \(percent)٪"
    }

    var speechRateText: String {
        let level = switch speechRate {
        case ..<0.35: "بطيء"
        case ...0.65: "عادي"
        default: "سريع"
        }
        return "سرعة الكلام: \(level)"
    }

    func select(_ sound: AlertSound) {
        guard speech.playAlert(sound, settings: settings) else {
            errorMessage = "ملف صوت التنبيه غير متوفر"
            return
        }
        settings.selectedSoundID = sound.id
    }

    func select(_ voice: VoiceGender) {
        settings.voice = voice
    }

    func previewVoice() {
        if !speech.speak("السلام عليكم", settings: settings) {
            errorMessage = "تعذر نطق العبارة"
        }
    }

    func previewAlert() {
        guard let sound = sounds.first(where: { $0.id == selectedSoundID }) else { return }
        if !speech.playAlert(sound, settings: settings) {
            errorMessage = "ملف صوت التنبيه غير متوفر"
        }
    }

    func handleImport(_ result: Result<URL, Error>) {
        do {
            let sound = try library.importSound(from: result.get())
            settings.importedSounds.append(sound)
            select(sound)
        } catch {
            errorMessage = "تعذر إضافة الملف الصوتي"
        }
    }

    func delete(_ sound: AlertSound) {
        guard sound.isImported else { return }
        library.delete(sound)
        settings.importedSounds.removeAll { $0.id == sound.id }
        if selectedSoundID == sound.id {
            settings.selectedSoundID = AlertSound.builtIn[0].id
        }
    }
}
