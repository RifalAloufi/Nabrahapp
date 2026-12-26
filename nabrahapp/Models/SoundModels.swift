import Foundation

struct AlertSound: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let fileName: String
    var isImported = false

    static let builtIn: [AlertSound] = [
        AlertSound(id: "salam", title: "السلام عليكم", fileName: "salam.m4a"),
        AlertSound(id: "nahnaha", title: "نحنحه", fileName: "nahnaha.m4a"),
        AlertSound(id: "hala", title: "هلا والله", fileName: "hala.m4a")
    ]
}

enum VoiceGender: String, Codable, CaseIterable, Identifiable {
    case male, female

    var id: Self { self }
    var title: String { self == .male ? "رجل" : "امرأة" }
}

struct SoundSettings: Codable {
    static let storageKey = "soundSettings"

    var selectedSoundID = AlertSound.builtIn[0].id
    var importedSounds: [AlertSound] = []
    var voice = VoiceGender.female
    var volume = 0.8
    var speechRate = 0.5
}
