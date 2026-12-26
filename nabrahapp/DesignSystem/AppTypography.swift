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
    
    // MARK: - Onboarding

    static let onboardingTitle = Font.custom(
        bold, size: 30, relativeTo: .largeTitle
    )

    static let onboardingSubtitle = Font.custom(
        regular, size: 20, relativeTo: .title3
    )

    static let onboardingSectionTitle = Font.custom(
        bold, size: 25, relativeTo: .title2
    )

    static let onboardingButton = Font.custom(
        bold, size: 24, relativeTo: .title2
    )
    
}
