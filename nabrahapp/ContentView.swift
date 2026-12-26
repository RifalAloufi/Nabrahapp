import SwiftUI

struct ContentView: View {

    @AppStorage("onboarding.completed")
    private var hasCompletedVoiceSetup = false

    @AppStorage("voice.gender")
    private var selectedVoice = "female"

    @AppStorage("voice.volume")
    private var voiceVolume = 0.8

    @AppStorage("voice.speed")
    private var speechSpeed = 0.5

    @State private var showSplash = true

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

                        selectedVoice = voice.rawValue
                        voiceVolume = volume
                        speechSpeed = speed

                        hasCompletedVoiceSetup = true
                    }
                )

            } else {

                HomeView(
                    onSettingsTap: {},
                    onGreetingTap: {}
                )
            }
        }
        .environment(\.locale, Locale(identifier: "ar-SA"))
        .environment(\.layoutDirection, .rightToLeft)
    }
}
