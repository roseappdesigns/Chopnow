import SwiftUI

struct DiscoverView: View {

    @StateObject private var viewModel = DiscoverViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {

                header

                mainContent
                    .padding(.top, contentTopPadding)

                Spacer()

                composer
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
            .background(
                ChopnowColors.background
                    .ignoresSafeArea()
            )
            .navigationDestination(
                item: Binding(
                    get: {
                        viewModel.selectedRecommendation
                    },
                    set: { newValue in
                        if newValue == nil {
                            viewModel.clearSelectedRecommendation()
                        }
                    }
                )
            ) { recommendation in
                RecommendationDetailView(
                    recommendation: recommendation
                )
            }
        }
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

        case .clarifying:
            clarificationContent
            
        case .failed(let message):
                failureContent(message: message)
            
        case .recommendations:
            recommendationsContent
            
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

    // MARK: - Clarification State

    private var clarificationContent: some View {
        VStack(spacing: 18) {

            Image(systemName: "questionmark.bubble.fill")
                .font(.system(size: 32))
                .foregroundStyle(ChopnowColors.primaryOrange)

            Text("Just one thing…")
                .font(
                    .system(
                        size: 26,
                        weight: .bold,
                        design: .rounded
                    )
                )
                .foregroundStyle(ChopnowColors.primaryText)

            Text(
                viewModel.clarificationReason?.question
                ?? "Can you tell me a little more?"
            )
            .font(.system(size: 17, weight: .medium))
            .foregroundStyle(ChopnowColors.primaryText)
            .multilineTextAlignment(.center)
            .frame(maxWidth: 290)

            Text("Your answer will help me narrow this down.")
                .font(.subheadline)
                .foregroundStyle(ChopnowColors.secondaryText)
                .multilineTextAlignment(.center)
        }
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
    
    // MARK: - Failure State

    private func failureContent(
        message: String
    ) -> some View {

        VStack(spacing: 18) {

            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 30))
                .foregroundStyle(ChopnowColors.primaryOrange)

            Text("Something went wrong")
                .font(
                    .system(
                        size: 25,
                        weight: .bold,
                        design: .rounded
                    )
                )
                .foregroundStyle(ChopnowColors.primaryText)

            Text(message)
                .font(.subheadline)
                .foregroundStyle(ChopnowColors.secondaryText)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 290)
        }
    }
    
    // MARK: - Recommendations State

    private var recommendationsContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                VStack(alignment: .leading, spacing: 6) {
                    Text("Here’s what fits")
                        .font(
                            .system(
                                size: 26,
                                weight: .bold,
                                design: .rounded
                            )
                        )
                        .foregroundStyle(ChopnowColors.primaryText)

                    Text(
                        "Based on what you told me, these are the strongest matches."
                    )
                    .font(.subheadline)
                    .foregroundStyle(ChopnowColors.secondaryText)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                ForEach(viewModel.recommendations) { recommendation in
                    RecommendationCard(
                        recommendation: recommendation
                    ) {
                        viewModel.selectRecommendation(recommendation)
                    }
                }
            }
            .padding(.bottom, 110)
        }
        .scrollIndicators(.hidden)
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
    
    private var contentTopPadding: CGFloat {
        switch viewModel.state {
        case .idle, .interpreting, .clarifying, .failed:
            return 95

        case .recommendations:
            return 24
        }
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
