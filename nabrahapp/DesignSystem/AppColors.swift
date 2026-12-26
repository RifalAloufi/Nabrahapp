import SwiftUI

enum AppColors {

    // MARK: - Brand Colors

    static let brandPrimary = Color(.brandPrimary)
    static let brandOrange = Color(.brandOrange)
    static let actionOrange = Color(.actionOrange)

    // MARK: - Surface Colors

    static let background = Color(.appBackground)
    static let backgroundMiddle = Color(.backgroundMiddle)
    static let cardSurface = Color(.cardSurface)

    // MARK: - Text Colors

    static let primaryText = brandPrimary
    static let secondaryText = Color(.secondaryText)
    static let disabledForeground = Color(.disabledForeground)

    // MARK: - Background Gradient

    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                cardSurface,
                backgroundMiddle,
                background
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
