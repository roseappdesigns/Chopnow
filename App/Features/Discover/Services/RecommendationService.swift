//
//  RecommendationService.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import Foundation

protocol RecommendationService {
    func recommendations(
        for request: InterpretedRequest
    ) async throws -> [FoodRecommendation]
}
// it receives the InterpretedRequest cause we much not re-interpret the user's raw text again
