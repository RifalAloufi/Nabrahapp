import Foundation

enum SpeechTone: String, CaseIterable, Identifiable, Codable {

    case happy
    case normal
    case sad
    case angry
    case surprised

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .happy: "فرحان"
        case .normal: "عادي"
        case .sad: "زعلان"
        case .angry: "معصب"
        case .surprised: "مصدوم"
        }
    }
}
