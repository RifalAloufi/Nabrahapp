import SwiftUI

struct SaveConfirmationView: View {

    let onDone: () -> Void

    @ScaledMetric(relativeTo: .body)
    private var cardWidth: CGFloat = 290

    var body: some View {

        VStack(alignment: .leading, spacing: AppSpacing.md) {

            Text("تم حفظها بنجاح")
                .font(AppTypography.confirmationTitle)
                .foregroundStyle(.primary)
                .accessibilityAddTraits(.isHeader)

            // TODO: Accessibility - Add a non-color indicator.
            Text("تقدر تميزها بالحدود الزرقاء اللي حولها")
                .font(AppTypography.secondaryText)
                .foregroundStyle(.secondary)

            Button(action: onDone) {

                Text("تم")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    // TODO: Accessibility - Review orange contrast.
                    .background(AppColors.brandOrange, in: Capsule())
            }
            .buttonStyle(.plain)
        }
        .padding(AppSpacing.lg)
        .frame(maxWidth: cardWidth)
        .background(
            .regularMaterial,
            in: RoundedRectangle(cornerRadius: 32)
        )
        .shadow(color: .black.opacity(0.15), radius: 12)
    }
}

#Preview {
    ZStack {

        Color.gray.opacity(0.3)
            .ignoresSafeArea()

        SaveConfirmationView(onDone: {})
            .padding()
    }
    .environment(\.locale, Locale(identifier: "ar-SA"))
    .environment(\.layoutDirection, .rightToLeft)
}
