import SwiftUI

enum AppColors {

    // MARK: - Brand Colors

    static let brandPrimary = Color(.brandPrimary)
    static let brandOrange = Color(.brandOrange)
    static let actionOrange = Color(.actionOrange)
    // MARK: - Logo Colors

    static let logoLightBlue = Color(
        red: 212/255, green: 235/255, blue: 248/255
    )

    static let logoBlueStart = Color(
        red: 61/255, green: 112/255, blue: 181/255
    )

    static let logoBlueEnd = Color(
        red: 26/255, green: 55/255, blue: 123/255
    )

    static let logoOrangeStart = Color(
        red: 243/255, green: 187/255, blue: 145/255
    )

    static let logoOrangeEnd = Color(
        red: 216/255, green: 146/255, blue: 85/255
    )
    

    // MARK: - Surface Colors

    static let background = Color(.appBackground)
    static let backgroundMiddle = Color(.backgroundMiddle)
    static let cardSurface = Color(.cardSurface)

    // MARK: - Settings
    static let settingsHighlight = brandPrimary.opacity(0.08)
    static let settingsBorder = Color(uiColor: .separator)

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
