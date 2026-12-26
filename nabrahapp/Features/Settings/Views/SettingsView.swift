import SwiftUI
import SwiftData

struct SettingsView: View {
    @State private var viewModel: SettingsViewModel
    @Environment(\.dismiss) private var dismiss

    init(viewModel: SettingsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        @Bindable var saved = viewModel.saved

        ZStack {
            AppColors.backgroundGradient
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {
                    header

                    ExpandableCard(title: "الصوت",
                                   isExpanded: viewModel.expandedSection == .sound,
                                   onToggle: { viewModel.toggle(.sound) }) {
                        SoundCardContent(viewModel: viewModel.sound)
                    }

                    ExpandableCard(title: "المحفوظات",
                                   isExpanded: viewModel.expandedSection == .saved,
                                   onToggle: { viewModel.toggle(.saved) }) {
                        SavedPhrasesContent(viewModel: viewModel.saved)
                    }
                }
                .padding(16)
            }
            .scrollDismissesKeyboard(.interactively)
            .accessibilityHidden(viewModel.saved.editing != nil)

            if viewModel.saved.editing != nil {
                EditPhraseDialog(viewModel: viewModel.saved)
            }
        }
        .errorAlert($saved.errorMessage)
        .toolbar(.hidden, for: .navigationBar)
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.light)
    }

    // العنوان يمين وزر الرجوع يسار مثل التصميم
    private var header: some View {
        HStack {
            Text("الإعدادات")
                .font(.title.bold())
                .foregroundStyle(AppColors.primaryText)
            Spacer()
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.black)
                    .frame(width: 36, height: 36)
                    .glass(in: Circle())
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel("رجوع")
        }
        .padding(.bottom, 8)
    }
}

private struct SettingsPreview: View {
    @Environment(\.modelContext) private var modelContext
    @State private var appContainer = AppContainer()

    var body: some View {
        SettingsView(viewModel: appContainer.makeSettingsViewModel(context: modelContext))
    }
}

#Preview {
    SettingsPreview()
        .modelContainer(for: Phrase.self, inMemory: true)
        .environment(\.locale, Locale(identifier: "ar-SA"))
}
