//
//  FoodRecommendation.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import Foundation

struct FoodRecommendation: Identifiable, Equatable, Hashable {
    let id: UUID

    let mealName: String
    let restaurantName: String
    let price: Int
    let estimatedDeliveryMinutes: Int
    let imageURL: URL?

    let matchReason: String
// this is the AI native, giving the user visibility into why the recommendation matches their interpreted intent
    init(
        id: UUID = UUID(),
        mealName: String,
        restaurantName: String,
        price: Int,
        estimatedDeliveryMinutes: Int,
        imageURL: URL? = nil,
        matchReason: String
    ) {
        self.id = id
        self.mealName = mealName
        self.restaurantName = restaurantName
        self.price = price
        self.estimatedDeliveryMinutes = estimatedDeliveryMinutes
        self.imageURL = imageURL
        self.matchReason = matchReason
    }
}
