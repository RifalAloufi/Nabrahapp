//
//  SplashView 2.swift
//  nabrahapp
//
//  Created by Lujain AlFrhan on 17/07/1448 AH.
//


import SwiftUI

struct SplashView: View {

    var body: some View {

        ZStack {

            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 35) {

                Spacer()

                logo
                    .accessibilityHidden(true)

                VStack(spacing: 10) {

                    Text("نَبْرَة")
                        .font(AppTypography.onboardingTitle)
                        .foregroundStyle(AppColors.primaryText)

                    Text("صوتك يعبر عنك")
                        .font(AppTypography.message)
                        .foregroundStyle(AppColors.secondaryText)
                }

                Spacer()
            }
            .padding(.horizontal, 24)
        }
    }

    // MARK: - Logo

    private var logo: some View {

        ZStack {

            Circle()
                .fill(AppColors.logoLightBlue.opacity(0.85))
                .frame(width: 150, height: 150)
                .position(x: 145, y: 88)

            blueBubble
                .frame(width: 166, height: 78)
                .position(x: 91, y: 82)

            orangeBubble
                .frame(width: 112, height: 62)
                .position(x: 204, y: 122)

            soundMarks
                .frame(width: 52, height: 65)
                .position(x: 238, y: 31)
        }
        .frame(width: 290, height: 176.35)
        .environment(\.layoutDirection, .leftToRight)
    }

    private var blueBubble: some View {

        SpeechBubbleShape(tail: .left)
            .fill(
                LinearGradient(
                    colors: [
                        AppColors.logoBlueStart,
                        AppColors.logoBlueEnd
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .shadow(
                color: AppColors.logoBlueEnd.opacity(0.18),
                radius: 7,
                y: 5
            )
            .overlay {

                HStack(spacing: 20) {

                    ForEach(0..<3, id: \.self) { _ in

                        Circle()
                            .fill(.white)
                            .frame(width: 10, height: 10)
                    }
                }
                .offset(y: -5)
            }
    }

    private var orangeBubble: some View {

        SpeechBubbleShape(tail: .right)
            .fill(
                LinearGradient(
                    colors: [
                        AppColors.logoOrangeStart,
                        AppColors.logoOrangeEnd
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .shadow(
                color: AppColors.logoOrangeEnd.opacity(0.18),
                radius: 7,
                y: 5
            )
            .overlay {

                SmileShape()
                    .stroke(
                        AppColors.logoBlueEnd,
                        style: StrokeStyle(
                            lineWidth: 4,
                            lineCap: .round
                        )
                    )
                    .frame(width: 58, height: 28)
                    .offset(y: -4)
            }
    }

    private var soundMarks: some View {

        ZStack {

            Capsule()
                .frame(width: 10, height: 26)
                .rotationEffect(.degrees(25))
                .offset(x: -5, y: -16)

            Capsule()
                .frame(width: 27, height: 10)
                .rotationEffect(.degrees(-22))
                .offset(x: 15, y: 3)

            Capsule()
                .frame(width: 28, height: 10)
                .offset(x: 19, y: 27)
        }
        .foregroundStyle(AppColors.logoOrangeEnd)
    }
}

// MARK: - Speech Bubble Shape

private struct SpeechBubbleShape: Shape {

    enum Tail {
        case left
        case right
    }

    let tail: Tail

    func path(in rect: CGRect) -> Path {

        let bodyHeight = rect.height - 14
        let radius: CGFloat = 13
        let width = rect.width

        var path = Path()

        path.move(to: CGPoint(x: radius, y: 0))

        path.addLine(to: CGPoint(x: width - radius, y: 0))

        path.addQuadCurve(
            to: CGPoint(x: width, y: radius),
            control: CGPoint(x: width, y: 0)
        )

        path.addLine(
            to: CGPoint(x: width, y: bodyHeight - radius)
        )

        path.addQuadCurve(
            to: CGPoint(x: width - radius, y: bodyHeight),
            control: CGPoint(x: width, y: bodyHeight)
        )

        switch tail {

        case .left:
            path.addLine(to: CGPoint(x: 43, y: bodyHeight))
            path.addLine(to: CGPoint(x: 25, y: rect.height))
            path.addLine(to: CGPoint(x: 25, y: bodyHeight))

        case .right:
            path.addLine(to: CGPoint(x: width - 43, y: bodyHeight))
            path.addLine(to: CGPoint(x: width - 25, y: rect.height))
            path.addLine(to: CGPoint(x: width - 25, y: bodyHeight))
        }

        path.addLine(to: CGPoint(x: radius, y: bodyHeight))

        path.addQuadCurve(
            to: CGPoint(x: 0, y: bodyHeight - radius),
            control: CGPoint(x: 0, y: bodyHeight)
        )

        path.addLine(to: CGPoint(x: 0, y: radius))

        path.addQuadCurve(
            to: CGPoint(x: radius, y: 0),
            control: .zero
        )

        path.closeSubpath()

        return path
    }
}

// MARK: - Smile Shape

private struct SmileShape: Shape {

    func path(in rect: CGRect) -> Path {

        var path = Path()

        path.move(
            to: CGPoint(x: 0, y: rect.height * 0.15)
        )

        path.addQuadCurve(
            to: CGPoint(
                x: rect.width,
                y: rect.height * 0.15
            ),
            control: CGPoint(
                x: rect.midX,
                y: rect.height * 1.55
            )
        )

        return path
    }
}

#Preview {
    SplashView()
        .environment(\.locale, Locale(identifier: "ar-SA"))
        .environment(\.layoutDirection, .rightToLeft)
}
