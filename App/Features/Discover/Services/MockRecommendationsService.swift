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

        let excludesChicken = request.exclusions.contains { constraint in
            constraint.value.lowercased() == "chicken"
        }

        let budget = request.budget?.value
        let mealIntent = request.mealIntent?.value.lowercased()

        if mealIntent == "dinner" {
            return [
                FoodRecommendation(
                    mealName: "Beef Dinner Plate",
                    restaurantName: "Kitchen 256",
                    price: 22_000,
                    estimatedDeliveryMinutes: 30,
                    matchReason: "Fits your updated dinner request."
                ),
                FoodRecommendation(
                    mealName: "Vegetable Curry",
                    restaurantName: "Urban Bites",
                    price: 18_000,
                    estimatedDeliveryMinutes: 27,
                    matchReason: "A dinner option that matches your latest preference."
                )
            ]
        }

        if budget == 15_000 {
            return [
                FoodRecommendation(
                    mealName: "Vegetable Rice Bowl",
                    restaurantName: "Fresh Bowl Kampala",
                    price: 13_500,
                    estimatedDeliveryMinutes: 23,
                    matchReason: "Stays within your updated UGX 15k budget."
                ),
                FoodRecommendation(
                    mealName: "Beef Samosa Combo",
                    restaurantName: "Urban Bites",
                    price: 14_000,
                    estimatedDeliveryMinutes: 20,
                    matchReason: "A lower-cost option that fits your new budget."
                )
            ]
        }

        if excludesChicken {
            return [
                FoodRecommendation(
                    mealName: "Beef Rice Bowl",
                    restaurantName: "Urban Bites",
                    price: 18_000,
                    estimatedDeliveryMinutes: 26,
                    matchReason: "Matches your request while excluding chicken."
                ),
                FoodRecommendation(
                    mealName: "Vegetable Stir Fry",
                    restaurantName: "Fresh Bowl Kampala",
                    price: 15_000,
                    estimatedDeliveryMinutes: 24,
                    matchReason: "A chicken-free option that stays within your budget."
                ),
                FoodRecommendation(
                    mealName: "Beef Wrap",
                    restaurantName: "Kitchen 256",
                    price: 19_000,
                    estimatedDeliveryMinutes: 30,
                    matchReason: "Fits your lunch request without chicken."
                )
            ]
        }

        return [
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
