import SwiftUI

struct HomeHeaderView: View {

    let onSettingsTap: () -> Void
    let onGreetingTap: () -> Void

    var body: some View {
        HStack {

            Button(action: onSettingsTap) {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(AppColors.brandPrimary, in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("الإعدادات")

            Spacer()

            Button(action: onGreetingTap) {
                Image(systemName: "person.wave.2.fill")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(AppColors.brandPrimary, in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("تشغيل التحية")
        }
    }
}

#Preview {
    HomeHeaderView(
        onSettingsTap: {},
        onGreetingTap: {}
    )
    .padding()
    .environment(\.layoutDirection, .rightToLeft)
}
