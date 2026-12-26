import SwiftUI
import SwiftData
struct SavedPhrasesContent: View {
    @Bindable var viewModel: SavedPhrasesViewModel

    var body: some View {
        VStack(spacing: 14) {
            searchField

            OutlinedBox {
                if viewModel.phrases.isEmpty {
                    Text(viewModel.searchText.isEmpty ? "ما فيه عبارات محفوظة" : "ما فيه نتائج")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, minHeight: 44)
                } else {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.phrases) { phrase in
                            row(phrase)
                            Divider()
                        }
                    }
                }
            }
        }
    }

    private var searchField: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundStyle(.gray)
            TextField("بحث", text: $viewModel.searchText)
        }
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.08), radius: 5)
    }

    private func row(_ phrase: Phrase) -> some View {
        let isOpen = viewModel.openMenuID == phrase.id
        return HStack {
            Text(phrase.text)
                .font(AppTypography.phrase)
                .foregroundStyle(AppColors.primaryText)
            Spacer()
            Button { viewModel.openMenuID = phrase.id } label: {
                Image(systemName: "ellipsis")
                    .foregroundStyle(isOpen ? .white : AppColors.primaryText)
                    .frame(width: 26, height: 26)
                    .glass(in: Circle(), tint: isOpen ? AppColors.primaryText : nil)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("خيارات \(phrase.text)")
            .popover(isPresented: Binding(
                get: { viewModel.openMenuID == phrase.id },
                set: { if !$0, viewModel.openMenuID == phrase.id { viewModel.openMenuID = nil } }
            )) {
                menu(phrase)
                    .presentationCompactAdaptation(.popover)
            }
        }
        .padding(.horizontal, 4)
        .background(isOpen ? AppColors.settingsHighlight : .clear, in: RoundedRectangle(cornerRadius: 8))
    }

    private func menu(_ phrase: Phrase) -> some View {
        VStack(spacing: 0) {
            menuButton("تعديل", icon: "pencil", color: AppColors.primaryText) {
                viewModel.startEditing(phrase)
            }
            Divider()
            menuButton("إزالة من المحفوظات", icon: "trash", color: .red) {
                viewModel.remove(phrase)
            }
        }
        .frame(width: 220)
        .environment(\.layoutDirection, .rightToLeft)
    }

    private func menuButton(_ title: String, icon: String, color: Color,
                            action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(title)
                Spacer()
                Image(systemName: icon)
            }
            .foregroundStyle(color)
            .padding(.horizontal, 14)
            .frame(height: 46)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
