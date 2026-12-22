import AVFoundation

protocol SpeechService {
    func speak(_ text: String, settings: SoundSettings)
}

final class SystemSpeechService: SpeechService {
    private let synthesizer = AVSpeechSynthesizer()

    func speak(_ text: String, settings: SoundSettings) {
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        synthesizer.stopSpeaking(at: .immediate)

        let utterance = AVSpeechUtterance(string: text)
        let wanted: AVSpeechSynthesisVoiceGender = settings.voice == .male ? .male : .female
        let arabic = AVSpeechSynthesisVoice.speechVoices().filter { $0.language.hasPrefix("ar") }

        if let voice = arabic.first(where: { $0.gender == wanted }) {
            utterance.voice = voice
        } else {
            utterance.voice = AVSpeechSynthesisVoice(language: "ar-SA")
            utterance.pitchMultiplier = settings.voice == .male ? 0.8 : 1.3
        }

        utterance.volume = Float(settings.volume)
        utterance.rate = Float(0.35 + settings.speechRate * 0.3)
        synthesizer.speak(utterance)
    }
}

