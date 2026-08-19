import SwiftUI

struct DiscoverView: View {

    @StateObject private var viewModel = DiscoverViewModel()

    var body: some View {
        VStack(spacing: 0) {

            header

            mainContent
                .padding(.top, 95)

            Spacer()

            composer
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .background(
            ChopnowColors.background
                .ignoresSafeArea()
        )
    }

    // MARK: - Header

    private var header: some View {
        HStack {

            HStack(spacing: 8) {
                Image("logo_chop_now")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 36)

                Text("Chopnow")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(ChopnowColors.primaryText)
            }

            Spacer()

            Image(systemName: "person.crop.circle")
                .font(.system(size: 34))
                .foregroundStyle(ChopnowColors.primaryOrange)
        }
        .padding(.top, 8)
    }

    // MARK: - Main Content

    @ViewBuilder
    private var mainContent: some View {
        switch viewModel.state {

        case .idle:
            idleContent

        case .interpreting:
            interpretingContent
        }
    }

    // MARK: - Idle State

    private var idleContent: some View {
        VStack(spacing: 20) {

            Image(systemName: "sparkles")
                .font(.title)
                .foregroundStyle(ChopnowColors.accentGold)

            Text("Hey Rose,\nwhat are we eating today?")
                .font(
                    .system(
                        size: 32,
                        weight: .bold,
                        design: .rounded
                    )
                )
                .multilineTextAlignment(.center)
                .lineSpacing(2)
                .foregroundStyle(ChopnowColors.primaryText)

            Text(
                "Tell me your craving, budget, or who you're ordering for."
            )
            .font(.subheadline)
            .foregroundStyle(ChopnowColors.secondaryText)
            .multilineTextAlignment(.center)
            .frame(maxWidth: 270)

            starterPrompts
        }
    }

    // MARK: - Interpreting State

    private var interpretingContent: some View {
        VStack(spacing: 18) {

            ZStack {

                Circle()
                    .fill(ChopnowColors.softOrange)
                    .frame(width: 72, height: 72)

                Image(systemName: "sparkles")
                    .font(.system(size: 28, weight: .medium))
                    .foregroundStyle(ChopnowColors.primaryOrange)
            }

            Text("Understanding your request…")
                .font(
                    .system(
                        size: 25,
                        weight: .bold,
                        design: .rounded
                    )
                )
                .foregroundStyle(ChopnowColors.primaryText)
                .multilineTextAlignment(.center)

            Text(viewModel.prompt)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(ChopnowColors.primaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white)
                )

            Text(
                "Looking at your craving, budget and who you're ordering for."
            )
            .font(.subheadline)
            .foregroundStyle(ChopnowColors.secondaryText)
            .multilineTextAlignment(.center)
            .frame(maxWidth: 290)

            ProgressView()
                .tint(ChopnowColors.primaryOrange)
                .padding(.top, 4)
        }
        .transition(
            .opacity.combined(
                with: .scale(scale: 0.97)
            )
        )
    }

    // MARK: - Starter Prompts

    private var starterPrompts: some View {
        HStack(spacing: 7) {

            promptChip(
                "Under UGX 20k",
                icon: "tag"
            )

            promptChip(
                "Something healthy",
                icon: "leaf"
            )

            promptChip(
                "Lunch for 2",
                icon: "person.2"
            )
        }
    }

    private func promptChip(
        _ title: String,
        icon: String
    ) -> some View {

        Button {
            viewModel.prompt = title
            viewModel.submitPrompt()
        } label: {

            HStack(spacing: 5) {

                Image(systemName: icon)

                Text(title)
            }
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(ChopnowColors.primaryOrange)
            .padding(.horizontal, 11)
            .padding(.vertical, 9)
            .background(
                Capsule()
                    .fill(ChopnowColors.softOrange)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Composer

    private var composer: some View {
        HStack(spacing: 12) {

            Image(systemName: "sparkles")
                .foregroundStyle(ChopnowColors.accentGold)

            TextField(
                "Tell Chopnow what you feel like eating…",
                text: $viewModel.prompt
            )
            .submitLabel(.send)
            .onSubmit {
                submitPrompt()
            }

            Spacer()

            Image(systemName: "mic")
                .font(.system(size: 17))
                .foregroundStyle(ChopnowColors.primaryOrange)

            Button {
                submitPrompt()
            } label: {

                Image(systemName: "arrow.up")
                    .font(
                        .system(
                            size: 15,
                            weight: .semibold
                        )
                    )
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(
                                viewModel.prompt
                                    .trimmingCharacters(
                                        in: .whitespacesAndNewlines
                                    )
                                    .isEmpty
                                ? ChopnowColors.primaryOrange.opacity(0.35)
                                : ChopnowColors.primaryOrange
                            )
                    )
            }
            .disabled(
                viewModel.prompt
                    .trimmingCharacters(
                        in: .whitespacesAndNewlines
                    )
                    .isEmpty
            )
        }
        .padding(.leading, 16)
        .padding(.trailing, 8)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white)
                .shadow(
                    color: .black.opacity(0.06),
                    radius: 12,
                    y: 4
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(
                    ChopnowColors.primaryOrange.opacity(0.08),
                    lineWidth: 1
                )
        )
    }

    // MARK: - Actions

    private func submitPrompt() {
        withAnimation(.easeInOut(duration: 0.25)) {
            viewModel.submitPrompt()
        }
    }
}

#Preview {
    DiscoverView()
}
