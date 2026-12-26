import SwiftUI
import SwiftData

struct HomeView: View {
    @State private var showSpeechError = false

    @State private var showSaveConfirmation = false
    @State private var restoreInputFocus = false
    @State private var showSaveError = false
    @State private var viewModel: HomeViewModel

    @FocusState private var isInputFocused: Bool

    @Environment(\.modelContext) private var modelContext

    @Query(filter: #Predicate<Phrase> { $0.isSaved })
    private var phrases: [Phrase]

    let onSettingsTap: () -> Void
    let onGreetingTap: () -> Void

    init(
        onSettingsTap: @escaping () -> Void,
        onGreetingTap: @escaping () -> Void,
        speechService: SpeechService? = nil
    ) {
        self.onSettingsTap = onSettingsTap
        self.onGreetingTap = onGreetingTap
        _viewModel = State(initialValue: HomeViewModel(
            speechService: speechService ?? SpeechService()
        ))
    }

    private var isMessageSaved: Bool {
        let text = viewModel.message.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        return phrases.contains { $0.text == text }
    }

    var body: some View {

        VStack(spacing: AppSpacing.xl) {

            HomeHeaderView(
                onSettingsTap: {
                    isInputFocused = false
                    onSettingsTap()
                },
                onGreetingTap: onGreetingTap
            )

            MessageInputView(
                text: $viewModel.message,
                inputFocus: $isInputFocused,
                isSaved: isMessageSaved,
                onSpeak: {
                    Task {
                        guard !viewModel.isGeneratingSpeech else {
                            return
                        }

                        if !(await viewModel.speakMessage()) {
                            showSpeechError = true
                        }
                    }
                },
                onBookmark: toggleBookmark,
                onClear: viewModel.clearMessage
            )

            PhraseGridView(
                phrases: phrases,
                onPhraseTap: viewModel.selectPhrase,
                onEmptyTap: {
                    isInputFocused = false
                },
                isInputFocused: isInputFocused,
                onExpand: {
                    isInputFocused = false
                }
            )

            ToneSelectorView(
                selectedTone: $viewModel.selectedTone
            )
            .padding(.bottom, AppSpacing.md)
        }
        .padding(.horizontal, AppSpacing.xl)
        .padding(.top, AppSpacing.xl)
        .background {
            AppColors.backgroundGradient
                .ignoresSafeArea()
        }
        .accessibilityHidden(showSaveConfirmation)
        .allowsHitTesting(!showSaveConfirmation)
        .overlay {

            if showSaveConfirmation {

                ZStack {

                    Color.black.opacity(0.25)
                        .ignoresSafeArea()
                        .accessibilityHidden(true)

                    SaveConfirmationView {
                        showSaveConfirmation = false
                        isInputFocused = restoreInputFocus
                    }
                    .padding()
                }
            }
        }
        .onAppear {
            isInputFocused = true
        }
        .alert("تعذر حفظ التغيير", isPresented: $showSaveError) {
            Button("تم", role: .cancel) {}
        } message: {
            Text("حاول مرة أخرى.")
        }
        .alert("تعذر نطق العبارة", isPresented: $showSpeechError) {
            Button("تم", role: .cancel) {}
        } message: {
            Text("تأكد من توفر صوت عربي على الجهاز، ثم حاول مرة أخرى.")
        }
    }
    // TODO: UX - Validate direct unbookmarking
    // with the team and target users.
    private func toggleBookmark() {
        do {
            let didSave = try PhraseRepository(context: modelContext)
                .toggleBookmark(for: viewModel.message)

            if didSave {
                restoreInputFocus = isInputFocused
                isInputFocused = false
                showSaveConfirmation = true
            }

        } catch {
            showSaveError = true
        }
    }
}

#Preview {
    HomeView(
        onSettingsTap: {},
        onGreetingTap: {}
    )
    .modelContainer(for: Phrase.self, inMemory: true)
    .environment(\.locale, Locale(identifier: "ar-SA"))
    .environment(\.layoutDirection, .rightToLeft)
}
