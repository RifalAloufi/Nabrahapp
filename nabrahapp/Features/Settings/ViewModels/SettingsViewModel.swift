import Foundation
import Observation

enum SettingsSection {
    case sound, saved
}

@MainActor
@Observable
final class SettingsViewModel {
    let sound: SoundSettingsViewModel
    let saved: SavedPhrasesViewModel
    private(set) var expandedSection: SettingsSection?

    init(sound: SoundSettingsViewModel, saved: SavedPhrasesViewModel) {
        self.sound = sound
        self.saved = saved
    }

    func toggle(_ section: SettingsSection) {
        expandedSection = expandedSection == section ? nil : section
        saved.openMenuID = nil
    }
}
