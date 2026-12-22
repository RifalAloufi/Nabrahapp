import AVFoundation

protocol SoundLibrary {
    func importSound(from url: URL) throws -> AlertSound
    func delete(_ sound: AlertSound)
    func play(_ sound: AlertSound, volume: Double)
}

final class FileSoundLibrary: SoundLibrary {
    private var player: AVAudioPlayer?
    private let folder = URL.applicationSupportDirectory.appending(path: "Sounds")

    /// ينسخ الملف الأصلي إلى داخل التطبيق، فيبقى حتى لو حذفه المستخدم من "الملفات"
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
        try? FileManager.default.removeItem(at: folder.appending(path: sound.fileName))
    }

    func play(_ sound: AlertSound, volume: Double) {
        let url = sound.isImported
            ? folder.appending(path: sound.fileName)
            : Bundle.main.url(forResource: sound.fileName, withExtension: nil)
        guard let url else { return }

        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        player = try? AVAudioPlayer(contentsOf: url)
        player?.volume = Float(volume)
        player?.play()
    }
}
