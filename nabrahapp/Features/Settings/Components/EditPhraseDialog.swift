import SwiftUI

struct EditPhraseDialog: View {
    @Bindable var viewModel: SavedPhrasesViewModel
    @FocusState private var isFocused: Bool

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture { viewModel.cancelEditing() }

            VStack(alignment: .leading, spacing: 8) {
                Text("تعديل العبارة")
                    .font(.title3.bold())
                    .foregroundStyle(AppColors.primaryText)
                    .padding(.bottom, 4)

                Text("العبارة المحفوظة")
                    .font(.caption)
                    .foregroundStyle(.gray)

                TextField("", text: $viewModel.draft)
                    .focused($isFocused)
                    .foregroundStyle(AppColors.primaryText)
                    .submitLabel(.done)
                    .onSubmit { viewModel.saveEditing() }
                    .padding(14)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(AppColors.settingsBorder))
                    .accessibilityLabel("العبارة المحفوظة")

                // في الاتجاه العربي أول زر يكون على اليمين
                HStack(spacing: 12) {
                    button("حفظ", background: AppColors.brandOrange, foreground: .white) {
                        viewModel.saveEditing()
                    }
                    .disabled(!viewModel.canSave)
                    .opacity(viewModel.canSave ? 1 : 0.5)

                    button("إلغاء", background: AppColors.settingsHighlight, foreground: AppColors.primaryText) {
                        viewModel.cancelEditing()
                    }
                }
                .padding(.top, 12)
            }
            .padding(18)
            .background(.white, in: RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, 24)
            .padding(.top, 100)
            .accessibilityAddTraits(.isModal)
        }
        .onAppear { isFocused = true }
    }

    private func button(_ title: String, background: Color, foreground: Color,
                        action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .bold()
                .foregroundStyle(foreground)
                .frame(maxWidth: .infinity, minHeight: 44)
                .glass(in: Capsule(), tint: background)
        }
        .buttonStyle(.plain)
    }
}
