import Foundation

struct Phrase: Identifiable, Codable, Equatable {
    enum Origin: String, Codable {
        case builtIn   // موجودة مع التطبيق
        case user      // أدخلها المستخدم من الواجهة الرئيسية
    }

    /// ثابت لا يتغير حتى لو تعدل النص
    let id: String
    var text: String
    let origin: Origin
    var isSaved: Bool

    /// العبارات الأساسية. لا تغير المعرفات بعد نشر التطبيق.
    static let seed: [Phrase] = [
        "السلام عليكم", "الأكل", "كيف حالك؟", "التحية", "الأماكن",
        "المشاعر", "ممكن تساعدني؟", "الصحة", "قهوة اليوم", "موعدي"
    ].enumerated().map { index, text in
        Phrase(id: "builtin.\(index)", text: text, origin: .builtIn, isSaved: true)
    }
}
