//
//  MockRecommendationsService.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import Foundation

struct MockRecommendationService: RecommendationService {

    func recommendations(
        for request: InterpretedRequest
    ) async throws -> [FoodRecommendation] {

        [
            FoodRecommendation(
                mealName: "Grilled Chicken Bowl",
                restaurantName: "Fresh Bowl Kampala",
                price: 18_000,
                estimatedDeliveryMinutes: 28,
                matchReason: "Fits your lunch request and stays under your UGX 20k budget."
            ),
            FoodRecommendation(
                mealName: "Chicken Wrap",
                restaurantName: "Urban Bites",
                price: 16_500,
                estimatedDeliveryMinutes: 24,
                matchReason: "A quick lunch option that keeps you within budget."
            ),
            FoodRecommendation(
                mealName: "Rice & Grilled Chicken",
                restaurantName: "Kitchen 256",
                price: 19_000,
                estimatedDeliveryMinutes: 32,
                matchReason: "Matches your lunch intent while staying below your budget limit."
            )
        ]
    }
}
// its existence is because the view model should ask the recommendation service for results not manufacture the results by itself
