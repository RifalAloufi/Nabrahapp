import SwiftUI

struct ContentView: View {

    var body: some View {

        HomeView(
            onSettingsTap: {},
            onGreetingTap: {}
        )
        .environment(\.locale, Locale(identifier: "ar-SA"))
        .environment(\.layoutDirection, .rightToLeft)
    }
}
