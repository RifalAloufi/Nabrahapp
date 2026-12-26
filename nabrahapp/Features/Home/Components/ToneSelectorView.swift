import SwiftUI

struct ToneSelectorView: View {

    @Binding var selectedTone: SpeechTone

    @ScaledMetric(relativeTo: .subheadline)
    private var iconSize: CGFloat = 21

    var body: some View {

        ViewThatFits(in: .horizontal) {

            toneButtons
                .fixedSize(horizontal: true, vertical: false)

            ScrollView(.horizontal) {
                toneButtons
            }
        }
        .padding(AppSpacing.xs)
        .frame(maxWidth: .infinity)
        .background(AppColors.cardSurface, in: Capsule())
        .shadow(
            color: AppColors.brandPrimary.opacity(0.15),
            radius: 6,
            x: 0,
            y: 4
        )
    }

    private var toneButtons: some View {

        HStack(spacing: AppSpacing.xs) {

            ForEach(SpeechTone.allCases) { tone in

                let isSelected = selectedTone == tone

                Button {
                    selectedTone = tone
                } label: {
                    HStack(spacing: AppSpacing.xs) {

                        Text(tone.title)
                            .font(
                                isSelected
                                ? AppTypography.selectedTone
                                : AppTypography.tone
                            )

                        Image(iconName(for: tone))
                            .resizable()
                            .scaledToFit()
                            .frame(width: iconSize, height: iconSize)
                            .accessibilityHidden(true)
                    }
                    .padding(.horizontal, AppSpacing.xs)
                    .frame(minWidth: 44, minHeight: 44)
                    .foregroundStyle(
                        isSelected ? .white : AppColors.brandPrimary
                    )
                    .background(
                        isSelected ? AppColors.brandPrimary : .clear,
                        in: Capsule()
                    )
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(
                    isSelected ? .isSelected : []
                )
            }
        }
    }

    private func iconName(for tone: SpeechTone) -> String {
        switch tone {
        case .happy: "ToneHappy"
        case .normal: "ToneNormal"
        case .sad: "ToneSad"
        case .angry: "ToneAngry"
        case .surprised: "ToneSurprised"
        }
    }
}

#Preview {
    @Previewable @State var selectedTone: SpeechTone = .normal

    ToneSelectorView(selectedTone: $selectedTone)
        .padding()
        .environment(\.locale, Locale(identifier: "ar-SA"))
        .environment(\.layoutDirection, .rightToLeft)
}
