import SwiftUI

struct SettingsView: View {
    @State private var viewModel: SettingsViewModel
    @Environment(\.dismiss) private var dismiss

    init(viewModel: SettingsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, Theme.backgroundBottom],
                           startPoint: .top, endPoint: .bottom)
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
        .toolbar(.hidden, for: .navigationBar)
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.light)
    }

    // العنوان يمين وزر الرجوع يسار مثل التصميم
    private var header: some View {
        HStack {
            Text("الإعدادات")
                .font(.title.bold())
                .foregroundStyle(Theme.primary)
            Spacer()
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.black)
                    .frame(width: 36, height: 36)
                    .glass(in: Circle())
            }
            .accessibilityLabel("رجوع")
        }
        .padding(.bottom, 8)
    }
}

#Preview {
    SettingsView(viewModel: AppContainer().makeSettingsViewModel())
}
