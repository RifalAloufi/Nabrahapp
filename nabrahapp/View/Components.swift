import SwiftUI

enum Theme {
    static let primary = Color(red: 0.18, green: 0.32, blue: 0.58)
    static let check = Color(red: 0.36, green: 0.52, blue: 0.86)
    static let orange = Color(red: 0.86, green: 0.58, blue: 0.31)
    static let highlight = Color(red: 0.95, green: 0.96, blue: 0.99)
    static let border = Color(uiColor: .separator)
    static let backgroundBottom = Color(red: 0.97, green: 0.96, blue: 0.93)
}

struct ChevronCircle: View {
    let isExpanded: Bool

    var body: some View {
        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
            .font(.caption.bold())
            .foregroundStyle(Theme.primary)
            .frame(width: 26, height: 26)
            .glass(in: Circle())
    }
}

struct BoxHeader: View {
    let title: String
    let isExpanded: Bool
    var font: Font = .subheadline.bold()
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title).font(font)
                Spacer()
                ChevronCircle(isExpanded: isExpanded)
            }
            .foregroundStyle(Theme.primary)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityValue(isExpanded ? "مفتوح" : "مغلق")
    }
}

struct ExpandableCard<Content: View>: View {
    let title: String
    let isExpanded: Bool
    let onToggle: () -> Void
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 20) {
            BoxHeader(title: title, isExpanded: isExpanded, font: .headline) {
                withAnimation(.easeInOut(duration: 0.25)) { onToggle() }
            }
            if isExpanded {
                content
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 16)
        .background(.white, in: RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.08), radius: 8, y: 3)
    }
}

/// الصندوق ذو الإطار الأزرق
struct OutlinedBox<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            content
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Theme.border))
    }
}

struct RadioMark: View {
    let isSelected: Bool

    var body: some View {
        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
            .font(.title3)
            .foregroundStyle(isSelected ? .white : Theme.primary.opacity(0.25),
                             isSelected ? Theme.check : .clear)
    }
}

/// شريط رفيع يمتلئ من اليمين إلى اليسار
struct ThinSlider: View {
    @Binding var value: Double
    let label: String
    var onEnd: () -> Void = {}

    private let thumb: CGFloat = 16

    var body: some View {
        GeometryReader { proxy in
            let track = proxy.size.width - thumb
            let x = thumb / 2 + track * (1 - value)
            let y = proxy.size.height / 2

            ZStack {
                Capsule()
                    .fill(.white)
                    .shadow(color: .black.opacity(0.25), radius: 2, y: 1)
                    .frame(height: 4)
                    .position(x: proxy.size.width / 2, y: y)
                Capsule()
                    .fill(Theme.primary)
                    .frame(width: track * value, height: 4)
                    .position(x: x + track * value / 2, y: y)
                Circle()
                    .fill(.white)
                    .overlay(Circle().stroke(Theme.border))
                    .frame(width: thumb, height: thumb)
                    .position(x: x, y: y)
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { drag in
                        let fromLeft = (drag.location.x - thumb / 2) / track
                        value = min(max(1 - fromLeft, 0), 1)
                    }
                    .onEnded { _ in onEnd() }
            )
        }
        .frame(height: 30)
        // نثبت الاتجاه هنا ونحسب العكس بأنفسنا حتى تكون الإحداثيات واضحة
        .environment(\.layoutDirection, .leftToRight)
        .accessibilityElement()
        .accessibilityLabel(label)
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: value = min(value + 0.1, 1)
            case .decrement: value = max(value - 0.1, 0)
            @unknown default: break
            }
            onEnd()
        }
    }
}

extension View {
    /// Liquid Glass في iOS 26، وخلفية بسيطة في الإصدارات الأقدم
    @ViewBuilder
    func glass(in shape: some Shape, tint: Color? = nil) -> some View {
        if #available(iOS 26.0, *) {
            glassEffect(.regular.tint(tint).interactive(), in: shape)
        } else {
            background(tint ?? Color.black.opacity(0.06), in: shape)
        }
    }

    func errorAlert(_ message: Binding<String?>) -> some View {
        alert(message.wrappedValue ?? "",
              isPresented: Binding(
                get: { message.wrappedValue != nil },
                set: { if !$0 { message.wrappedValue = nil } }
              )) {
            Button("حسناً", role: .cancel) {}
        }
    }
}
