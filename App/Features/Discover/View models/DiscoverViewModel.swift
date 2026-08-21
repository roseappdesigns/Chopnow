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
        recommendationService: RecommendationService? = nil
    ) {
        self.interpretationService =
            interpretationService ?? MockInterpretationService()

        self.interpretationPolicy =
            interpretationPolicy ?? InterpretationPolicy()

        self.recommendationService =
            recommendationService ?? MockRecommendationService()
    }
   
    @Published private(set) var recommendations: [FoodRecommendation] = []

    private let recommendationService: RecommendationService
    
    @Published private(set) var selectedRecommendation: FoodRecommendation?
    
    func submitPrompt() {
        let trimmedPrompt = prompt.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedPrompt.isEmpty else { return }

        state = .interpreting

        Task {
            do {
                let request = try await interpretationService.interpret(
                    prompt: trimmedPrompt
                )

                handleInterpretation(request)

            }
            catch {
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
    
}
// this knows which recommendation was selected
