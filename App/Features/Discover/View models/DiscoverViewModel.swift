//
//  DiscoverViewModel.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation
import Combine
// Combine was added because ObservableObject and Published come from it

@MainActor
final class DiscoverViewModel: ObservableObject {

    @Published private(set) var state: DiscoverState = .idle
//    The view can observe the state from the above thus cannot change it directly
    @Published var prompt: String = ""
//    Raw text the user typed (it remains for correction and persistence)

    @Published private(set) var interpretedRequest: InterpretedRequest?
    @Published private(set) var clarificationReason: ClarificationReason?
    
    private let interpretationPolicy: InterpretationPolicy
    private let interpretationService: InterpretationService

    init(
        interpretationService: InterpretationService? = nil,
        interpretationPolicy: InterpretationPolicy? = nil,
        recommendationService: RecommendationService? = nil,
        refinementService: RefinementService? = nil
    ) {
        self.interpretationService =
            interpretationService ?? MockInterpretationService()

        self.interpretationPolicy =
            interpretationPolicy ?? InterpretationPolicy()

        self.recommendationService =
            recommendationService ?? MockRecommendationService()

        self.refinementService =
            refinementService ?? MockRefinementService()
    }
   
    @Published private(set) var recommendations: [FoodRecommendation] = []

    private let recommendationService: RecommendationService
    
    @Published private(set) var selectedRecommendation: FoodRecommendation?
    
    @Published private(set) var session: DiscoverSession?
    
    private let refinementService: RefinementService
    
    func submitPrompt() {
        let trimmedPrompt = prompt.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedPrompt.isEmpty else { return }

        if state == .recommendations,
           let currentRequest = session?.interpretedRequest {

            Task {
                await refineRecommendations(
                    message: trimmedPrompt,
                    currentRequest: currentRequest
                )
            }

            return
        }

        state = .interpreting

        Task {
            do {
                let request = try await interpretationService.interpret(
                    prompt: trimmedPrompt
                )

                handleInterpretation(request)

            } catch {
                state = .failed(
                    message: "I couldn’t understand that right now. Please try again."
                )
            }
        }
    }
    
    func handleInterpretation(
        _ request: InterpretedRequest
    ) {
        interpretedRequest = request

        session = DiscoverSession(
            originalPrompt: prompt,
            interpretedRequest: request
        )

        let decision = interpretationPolicy.evaluate(
            request: request
        )

        switch decision {
        case .proceed:
            clarificationReason = nil

            Task {
                await loadRecommendations(for: request)
            }

        case .clarify(let reason):
            clarificationReason = reason
            state = .clarifying
        }
    }
    
    private func loadRecommendations(
        for request: InterpretedRequest
    ) async {
        do {
            let results = try await recommendationService.recommendations(
                for: request
            )

            recommendations = results
            session?.recommendations = results
            session?.updatedAt = Date()
            state = .recommendations

        } catch {
            state = .failed(
                message: "I couldn’t load recommendations right now. Please try again."
            )
        }
    }
    
    func selectRecommendation(
        _ recommendation: FoodRecommendation
    ) {
        selectedRecommendation = recommendation
    }
    
    func clearSelectedRecommendation() {
        selectedRecommendation = nil
    }
    
    private func refineRecommendations(
        message: String,
        currentRequest: InterpretedRequest
    ) async {

        state = .interpreting

        do {
            let refinementRequest = RefinementRequest(
                message: message,
                currentRequest: currentRequest
            )

            let updatedRequest = try await refinementService.refine(
                request: refinementRequest
            )

            interpretedRequest = updatedRequest

            session?.interpretedRequest = updatedRequest
            session?.updatedAt = Date()

            await loadRecommendations(
                for: updatedRequest
            )

        } catch {
            state = .failed(
                message: "I couldn’t update those recommendations right now."
            )
        }
    }
    
}
// this knows which recommendation was selected
