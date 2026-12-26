import SwiftUI
import SwiftData

struct ContentView: View {
    @AppStorage("onboarding.completed")
    private var hasCompletedVoiceSetup = false

    @Environment(\.modelContext) private var modelContext
    @State private var appContainer = AppContainer()
    @State private var showSplash = true
    @State private var showSettings = false
    @State private var audioError: String?

    var body: some View {
        Group {
            if showSplash {
                SplashView()
                    .task {
                        try? await Task.sleep(for: .seconds(1.5))
                        guard !Task.isCancelled else { return }
                        showSplash = false
                    }

            } else if !hasCompletedVoiceSetup {
                VoiceSetupView(
                    onStart: { voice, volume, speed in
                        appContainer.saveVoicePreferences(
                            voice: voice,
                            volume: volume,
                            speed: speed
                        )
                        hasCompletedVoiceSetup = true
                    },
                    onPreview: { voice, volume, speed in
                        if !appContainer.previewVoice(
                            voice: voice,
                            volume: volume,
                            speed: speed
                        ) {
                            audioError = "تعذر نطق العبارة"
                        }
                    }
                )

            } else {
                NavigationStack {
                    HomeView(
                        onSettingsTap: { showSettings = true },
                        onGreetingTap: {
                            if !appContainer.playSelectedAlert() {
                                audioError = "ملف صوت التنبيه غير متوفر"
                            }
                        },
                        speechService: appContainer.speech
                    )
                    .toolbar(.hidden, for: .navigationBar)
                    .navigationDestination(isPresented: $showSettings) {
                        SettingsView(viewModel: appContainer.makeSettingsViewModel(
                            context: modelContext
                        ))
                    }
                }
            }
        }
        .environment(\.locale, Locale(identifier: "ar-SA"))
        .environment(\.layoutDirection, .rightToLeft)
        .errorAlert($audioError)
    }
}
