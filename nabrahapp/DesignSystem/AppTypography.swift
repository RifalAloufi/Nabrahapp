import SwiftUI

enum AppTypography {

    private static let regular = "NotoSansArabic-Regular"
    private static let bold = "NotoSansArabic-Bold"

    // MARK: - Communication

    // TODO: Accessibility - Consider 17 pt.
    static let message = Font.custom(
        regular, size: 16, relativeTo: .body
    )

    // TODO: Accessibility - Consider 17 pt.
    static let phrase = Font.custom(
        regular, size: 16, relativeTo: .body
    )

    // MARK: - Speech Tones

    // TODO: Accessibility - Consider 15 pt.
    static let tone = Font.custom(
        regular, size: 12, relativeTo: .subheadline
    )

    // TODO: Accessibility - Consider 15 pt.
    static let selectedTone = Font.custom(
        bold, size: 13, relativeTo: .subheadline
    )

    // MARK: - Feedback

    static let confirmationTitle: Font = .headline
    static let secondaryText: Font = .subheadline
}
