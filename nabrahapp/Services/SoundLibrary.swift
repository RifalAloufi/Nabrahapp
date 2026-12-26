import AVFoundation

@MainActor
protocol SoundLibrary {
    func importSound(from url: URL) throws -> AlertSound
    func delete(_ sound: AlertSound)
    func play(_ sound: AlertSound, volume: Double) -> Bool
    func stop()
}

@MainActor
final class FileSoundLibrary: SoundLibrary {
    private var player: AVAudioPlayer?
    private let folder = URL.applicationSupportDirectory.appending(path: "Sounds")

    func importSound(from url: URL) throws -> AlertSound {
        let hasAccess = url.startAccessingSecurityScopedResource()
        defer { if hasAccess { url.stopAccessingSecurityScopedResource() } }

        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)

        let id = UUID().uuidString
        let fileName = "\(id).\(url.pathExtension)"
        let destination = folder.appending(path: fileName)
        try FileManager.default.copyItem(at: url, to: destination)

        do {
            // نتأكد أن الملف قابل للتشغيل قبل اعتماده
            _ = try AVAudioPlayer(contentsOf: destination)
        } catch {
            try? FileManager.default.removeItem(at: destination)
            throw error
        }

        return AlertSound(id: id,
                          title: url.deletingPathExtension().lastPathComponent,
                          fileName: fileName,
                          isImported: true)
    }

    func delete(_ sound: AlertSound) {
        guard sound.isImported else { return }
        stop()
        try? FileManager.default.removeItem(at: folder.appending(path: sound.fileName))
    }

    func play(_ sound: AlertSound, volume: Double) -> Bool {
        let url = sound.isImported
            ? folder.appending(path: sound.fileName)
            : Bundle.main.url(forResource: sound.fileName, withExtension: nil)
        stop()
        guard let url else { return false }
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
            try AVAudioSession.sharedInstance().setActive(true)
            let audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer.volume = Float(min(max(volume, 0), 1))
            player = audioPlayer
            return audioPlayer.play()
        } catch {
            return false
        }
    }

    func stop() {
        player?.stop()
        player = nil
    }
}
