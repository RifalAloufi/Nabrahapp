import SwiftUI

struct MessageInputView: View {

    @Binding var text: String
    let inputFocus: FocusState<Bool>.Binding

    let isSaved: Bool
    let onSpeak: () -> Void
    let onBookmark: () -> Void
    let onClear: () -> Void

    @ScaledMetric(relativeTo: .body)
    private var iconSize: CGFloat = 20

    private var isEmpty: Bool {
        text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {

        HStack(spacing: AppSpacing.sm) {

            HStack(spacing: AppSpacing.xs) {

                // Message input
                TextField(
                    "اكتبه هنا…",
                    text: $text,
                    axis: .vertical
                )
                .font(AppTypography.message)
                .foregroundStyle(AppColors.primaryText)
                .multilineTextAlignment(.leading)
                .lineLimit(1...5)
                .focused(inputFocus)

                // Clear button
                if !text.isEmpty {
                    Button(action: onClear) {
                        Image(systemName: "xmark.circle.fill")
                            .frame(
                                width: 44,
                                height: 44,
                                alignment: .trailing
                            )
                            .contentShape(Rectangle())
                    }
                    .accessibilityLabel("مسح النص")
                }

                // Bookmark button
                Button(action: onBookmark) {
                    Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .disabled(isEmpty)
                .accessibilityLabel(
                    isSaved ? Text("إزالة الحفظ") : Text("حفظ العبارة")
                )
            }
            .foregroundStyle(AppColors.brandPrimary)
            .padding(.horizontal, AppSpacing.sm)
            .frame(minHeight: 45)
            .background(AppColors.cardSurface)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(
                color: AppColors.brandPrimary.opacity(0.15),
                radius: 6,
                x: 0,
                y: 4
            )

            // Speak button
            Button(action: onSpeak) {
                Image(systemName: "play.fill")
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)

                    // TODO: Accessibility - Review orange contrast.
                    .background(AppColors.brandOrange, in: Circle())
            }
            .disabled(isEmpty)
            .accessibilityLabel("نطق العبارة")
        }
        .font(.system(size: min(iconSize, 28)))
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var message = ""
    @Previewable @FocusState var isInputFocused: Bool

    MessageInputView(
        text: $message,
        inputFocus: $isInputFocused,
        isSaved: false,
        onSpeak: {},
        onBookmark: {},
        onClear: { message = "" }
    )
    .padding()
    .environment(\.locale, Locale(identifier: "ar-SA"))
    .environment(\.layoutDirection, .rightToLeft)
}
