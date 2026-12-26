import SwiftUI
import UniformTypeIdentifiers

struct SoundCardContent: View {
    @Bindable var viewModel: SoundSettingsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            heading("اختار صوت التنبيه اللي يريحك")
            alertBox

            heading("اختار المناسب لك")
                .padding(.top, 8)
            voiceBox
            volumeBox
        }
        .fileImporter(isPresented: $viewModel.isImporterPresented,
                      allowedContentTypes: [.audio]) { result in
            viewModel.handleImport(result)
        }
        .errorAlert($viewModel.errorMessage)
    }

    private func heading(_ text: String) -> some View {
        Text(text)
            .font(.subheadline.bold())
            .foregroundStyle(AppColors.primaryText)
    }

    private var alertBox: some View {
        OutlinedBox {
            BoxHeader(title: "صوت التنبيه", isExpanded: viewModel.isSoundListExpanded) {
                withAnimation { viewModel.isSoundListExpanded.toggle() }
            }

            if viewModel.isSoundListExpanded {
                ForEach(viewModel.sounds) { sound in
                    soundRow(sound)
                }
                addButton
            }
        }
    }

    private func soundRow(_ sound: AlertSound) -> some View {
        let isSelected = viewModel.selectedSoundID == sound.id
        return Button { viewModel.select(sound) } label: {
            HStack {
                Text(sound.title)
                    .font(AppTypography.message)
                    .lineLimit(1)
                Spacer()
                RadioMark(isSelected: isSelected)
            }
            .foregroundStyle(AppColors.primaryText)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .contextMenu {
            if sound.isImported {
                Button("حذف", systemImage: "trash", role: .destructive) {
                    viewModel.delete(sound)
                }
            }
        }
    }

    private var addButton: some View {
        Button { viewModel.isImporterPresented = true } label: {
            HStack {
                Image(systemName: "plus").foregroundStyle(AppColors.brandOrange)
                Text("إضافة صوت من مصدر خارجي")
                    .font(.footnote)
                    .foregroundStyle(AppColors.primaryText)
                Spacer()
            }
            .padding(10)
            .glass(in: RoundedRectangle(cornerRadius: 8), tint: AppColors.primaryText.opacity(0.1))
        }
        .buttonStyle(.plain)
    }

    private var voiceBox: some View {
        OutlinedBox {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(VoiceGender.allCases) { voice in
                        let isSelected = viewModel.selectedVoice == voice
                        Button { viewModel.select(voice) } label: {
                            HStack {
                                RadioMark(isSelected: isSelected)
                                Text(voice.title)
                                    .font(AppTypography.message)
                                    .foregroundStyle(AppColors.primaryText)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(isSelected ? .isSelected : [])
                    }
                }
                Spacer()
                Button { viewModel.previewVoice() } label: {
                    Image(systemName: "play.fill")
                        .font(.caption)
                        .foregroundStyle(.white)
                        .frame(width: 44, height: 44)
                        .glass(in: Circle(), tint: AppColors.brandOrange)
                }
                .accessibilityLabel("تجربة الصوت")
            }
        }
    }

    private var volumeBox: some View {
        OutlinedBox {
            BoxHeader(title: "مستوى الصوت", isExpanded: viewModel.isVolumeExpanded) {
                withAnimation { viewModel.isVolumeExpanded.toggle() }
            }

            if viewModel.isVolumeExpanded {
                caption(viewModel.volumeText)
                ThinSlider(value: $viewModel.volume, label: viewModel.volumeText) {
                    viewModel.previewAlert()
                }

                caption(viewModel.speechRateText)
                ThinSlider(value: $viewModel.speechRate, label: viewModel.speechRateText) {
                    viewModel.previewVoice()
                }
            }
        }
    }

    private func caption(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundStyle(AppColors.primaryText)
    }
}
