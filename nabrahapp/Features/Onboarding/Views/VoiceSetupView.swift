import SwiftUI

struct VoiceSetupView: View {

    enum VoiceType: String {
        case female
        case male
    }

    @State private var selectedVoice: VoiceType?
    @State private var voiceVolume: Double = 0.8
    @State private var speechSpeed: Double = 0.5

    let onStart: (VoiceType, Double, Double) -> Void

    var onPreview: ((VoiceType, Double, Double) -> Void)? = nil

    var body: some View {

        VStack(spacing: AppSpacing.xl) {

            ScrollView {

                VStack(alignment: .leading, spacing: 32) {

                    header

                    VStack(spacing: 20) {

                        voiceOption(
                            title: "امرأة",
                            voice: .female
                        )

                        voiceOption(
                            title: "رجل",
                            voice: .male
                        )
                    }

                    voiceSettingsCard
                }
                .padding(AppSpacing.xl)
            }

            startButton
                .padding(.horizontal, AppSpacing.xl)
                .padding(.bottom, AppSpacing.md)
        }
        .background {
            AppColors.background
                .ignoresSafeArea()
        }
    }

    // MARK: - Header

    private var header: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("اختار صوتك")
                .font(AppTypography.onboardingTitle)

            Text("اختار المناسب لك")
                .font(AppTypography.onboardingSubtitle)
        }
        .foregroundStyle(AppColors.primaryText)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Voice Option

    private func voiceOption(
        title: LocalizedStringKey,
        voice: VoiceType
    ) -> some View {

        HStack(spacing: 14) {

            Button {

                selectedVoice = voice

            } label: {

                HStack(spacing: 14) {

                    Image(systemName:
                        selectedVoice == voice
                        ? "checkmark.circle.fill"
                        : "circle"
                    )
                    .font(.system(size: 30))
                    .foregroundStyle(
                        selectedVoice == voice
                        ? AppColors.brandPrimary
                        : AppColors.disabledForeground
                    )

                    Text(title)
                        .font(AppTypography.onboardingSectionTitle)
                        .foregroundStyle(AppColors.primaryText)

                    Spacer(minLength: 0)
                }
                .frame(minHeight: 44)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityAddTraits(
                selectedVoice == voice ? .isSelected : []
            )

            Button {

                onPreview?(voice, voiceVolume, speechSpeed)

            } label: {

                Image(systemName: "play.fill")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        AppColors.brandOrange,
                        in: Circle()
                    )
            }
            .buttonStyle(.plain)
            .disabled(onPreview == nil)
            .accessibilityLabel(
                voice == .female
                ? Text("معاينة صوت امرأة")
                : Text("معاينة صوت رجل")
            )
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 22)
        .glassEffect(
            .regular,
            in: RoundedRectangle(cornerRadius: 23)
        )
    }

    // MARK: - Voice Settings

    private var voiceSettingsCard: some View {

        VStack(alignment: .leading, spacing: 26) {

            Text("مستوى الصوت")
                .font(AppTypography.onboardingSectionTitle)

            VStack(alignment: .leading, spacing: 12) {

                Text("ارتفاع الصوت: \(Int(voiceVolume * 100))٪")
                    .font(AppTypography.message)

                Slider(value: $voiceVolume, in: 0...1)
                    .accessibilityLabel("ارتفاع الصوت")
            }

            VStack(alignment: .leading, spacing: 12) {

                Text("سرعة الكلام: \(speedLabel)")
                    .font(AppTypography.message)

                Slider(value: $speechSpeed, in: 0...1)
                    .accessibilityLabel("سرعة الكلام")
                    .accessibilityValue(Text(speedLabel))
            }
        }
        .foregroundStyle(AppColors.primaryText)
        .tint(AppColors.brandPrimary)
        .padding(26)
        .glassEffect(
            .regular,
            in: RoundedRectangle(cornerRadius: 23)
        )
    }

    // MARK: - Start Button

    private var startButton: some View {

        Button {

            guard let selectedVoice else { return }

            onStart(
                selectedVoice,
                voiceVolume,
                speechSpeed
            )

        } label: {

            Text("ابدأ")
                .font(AppTypography.onboardingButton)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, minHeight: 46)
        }
        .buttonStyle(.glassProminent)
        .buttonBorderShape(.capsule)
        .tint(AppColors.brandOrange)
        .disabled(selectedVoice == nil)
    }

    private var speedLabel: String {

        switch speechSpeed {

        case 0..<0.3:
            return "بطيء"

        case 0.3..<0.7:
            return "عادي"

        default:
            return "سريع"
        }
    }
}

#Preview {

    VoiceSetupView(
        onStart: { _, _, _ in }
    )
    .environment(\.locale, Locale(identifier: "ar-SA"))
    .environment(\.layoutDirection, .rightToLeft)
}
