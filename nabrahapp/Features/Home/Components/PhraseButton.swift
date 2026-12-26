import SwiftUI

struct PhraseButton: View {

    let text: String
    let isSaved: Bool
    let onTap: () -> Void

    var body: some View {

        Button(action: onTap) {

            Text(text)
                .font(AppTypography.phrase)
                .foregroundStyle(AppColors.primaryText)
                .multilineTextAlignment(.center)
                .padding(AppSpacing.sm)
                .frame(maxWidth: .infinity, minHeight: 44)
                .background(AppColors.cardSurface)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(
                            isSaved ? AppColors.brandPrimary : .clear,
                            lineWidth: 1.5
                        )
                }
                .shadow(
                    color: AppColors.brandPrimary.opacity(0.15),
                    radius: 6, x: 0, y: 4
                )
        }
        .buttonStyle(.plain)

        // TODO: Accessibility - Add a non-color saved indicator.
        .accessibilityValue(isSaved ? Text("محفوظة") : Text("غير محفوظة"))
        .accessibilityHint("إضافة العبارة إلى حقل الكتابة")
    }
}

#Preview {
    VStack(spacing: AppSpacing.lg) {

        PhraseButton(
            text: "السلام عليكم",
            isSaved: false,
            onTap: {}
        )

        PhraseButton(
            text: "إذا ممكن قهوة",
            isSaved: true,
            onTap: {}
        )
    }
    .padding()
}
