import SwiftUI

struct PhraseGridView: View {

    let phrases: [Phrase]
    let onPhraseTap: (Phrase) -> Void

    var onEmptyTap: () -> Void = {}
    var isInputFocused = false
    var onExpand: () -> Void = {}

    @State private var hasMorePhrases = false

    var body: some View {

        GeometryReader { geometry in

            ScrollView {

                PhraseFlowLayout(spacing: AppSpacing.md) {

                    ForEach(phrases) { phrase in

                        PhraseButton(
                            text: phrase.text,
                            isSaved: phrase.isSaved,
                            onTap: {
                                onPhraseTap(phrase)
                            }
                        )
                    }
                }
                .padding(.vertical, AppSpacing.sm)
                .frame(
                    maxWidth: .infinity,
                    minHeight: geometry.size.height,
                    alignment: .topLeading
                )
                .background {
                    Color.clear
                        .contentShape(Rectangle())
                        .onTapGesture(perform: onEmptyTap)
                        .accessibilityHidden(true)
                }
            }
            .scrollDismissesKeyboard(.never)
            .onScrollGeometryChange(for: Bool.self) { geometry in

                geometry.visibleRect.maxY
                    < geometry.contentSize.height - 1

            } action: { _, newValue in

                hasMorePhrases = newValue
            }
            .overlay(alignment: .bottomLeading) {

                if hasMorePhrases && isInputFocused {

                    Button(action: onExpand) {

                        Image(systemName: "chevron.down")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.white)
                            .frame(width: 24, height: 24)
                            .background(
                                AppColors.brandOrange,
                                in: Circle()
                            )
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("عرض المزيد من العبارات")
                    .accessibilityHint(
                        "يوسع المساحة المتاحة للعبارات"
                    )
                }
            }
        }
    }
}

// MARK: - Adaptive Column Layout

private struct PhraseFlowLayout: Layout {

    let spacing: CGFloat

    private let minimumWidth: CGFloat = 44
    private let preferredColumnCount = 3

    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {

        let width = proposal.width
            .flatMap { $0.isFinite ? $0 : nil }
            ?? subviews.reduce(CGFloat.zero) {
                $0 + max(
                    minimumWidth,
                    $1.sizeThatFits(.unspecified).width
                ) + spacing
            }

        let frames = arrange(subviews, width: width)

        return CGSize(
            width: width,
            height: frames.map(\.maxY).max() ?? 0
        )
    }

    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {

        for (view, frame) in zip(
            subviews,
            arrange(subviews, width: bounds.width)
        ) {

            view.place(
                at: CGPoint(
                    x: bounds.minX + frame.minX,
                    y: bounds.minY + frame.minY
                ),
                anchor: .topLeading,
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    private func arrange(
        _ subviews: Subviews,
        width: CGFloat
    ) -> [CGRect] {

        guard width > 0 else { return [] }

        let columnCount = max(
            1,
            min(
                preferredColumnCount,
                Int((width + spacing) / (minimumWidth + spacing))
            )
        )

        let columnWidth = (
            width - CGFloat(columnCount - 1) * spacing
        ) / CGFloat(columnCount)

        func spanWidth(_ span: Int) -> CGFloat {

            CGFloat(span) * columnWidth
                + CGFloat(span - 1) * spacing
        }

        // Measure how many columns each phrase needs
        let spans = subviews.map { view in

            let idealWidth = view.sizeThatFits(.unspecified).width

            return (1...columnCount).first {
                spanWidth($0) >= idealWidth
            } ?? columnCount
        }

        // Group phrases into rows
        var rows: [[Int]] = []
        var row: [Int] = []
        var usedColumns = 0

        for (index, span) in spans.enumerated() {

            if usedColumns + span > columnCount {
                rows.append(row)
                row = []
                usedColumns = 0
            }

            row.append(index)
            usedColumns += span
        }

        if !row.isEmpty {
            rows.append(row)
        }

        // Position and center each row
        var frames: [CGRect] = []
        var y: CGFloat = 0

        for row in rows {

            let occupiedColumns = row.reduce(0) {
                $0 + spans[$1]
            }

            let rowWidth = spanWidth(occupiedColumns)

            let sizes = row.map { index in

                let itemWidth = spanWidth(spans[index])

                let size = subviews[index].sizeThatFits(
                    ProposedViewSize(
                        width: itemWidth,
                        height: nil
                    )
                )

                return CGSize(
                    width: itemWidth,
                    height: size.height
                )
            }

            let rowHeight = sizes.map(\.height).max() ?? 0

            var x = (width - rowWidth) / 2

            for size in sizes {

                frames.append(
                    CGRect(
                        x: x,
                        y: y,
                        width: size.width,
                        height: rowHeight
                    )
                )

                x += size.width + spacing
            }

            y += rowHeight + spacing
        }

        return frames
    }
}

// MARK: - Preview

#Preview {

    PhraseGridView(
        phrases: [
            Phrase(text: "مرحبا"),
            Phrase(text: "شكرًا"),
            Phrase(text: "تمام"),
            Phrase(text: "كيف التحدي؟"),
            Phrase(text: "أبغى قهوة V60 بدون إضافات", isSaved: true),
            Phrase(text: "يعطيك العافية")
        ],
        onPhraseTap: { _ in }
    )
    .padding()
    .environment(\.locale, Locale(identifier: "ar-SA"))
    .environment(\.layoutDirection, .rightToLeft)
}
