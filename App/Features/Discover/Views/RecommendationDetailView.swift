//
//  RecommendationDetailView.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import SwiftUI

struct RecommendationDetailView: View {

    let recommendation: FoodRecommendation

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                RoundedRectangle(cornerRadius: 24)
                    .fill(ChopnowColors.softOrange)
                    .frame(height: 260)
                    .overlay(
                        Image(systemName: "fork.knife")
                            .font(.system(size: 48))
                            .foregroundStyle(ChopnowColors.primaryOrange)
                    )

                VStack(alignment: .leading, spacing: 8) {

                    Text(recommendation.mealName)
                        .font(
                            .system(
                                size: 28,
                                weight: .bold,
                                design: .rounded
                            )
                        )
                        .foregroundStyle(ChopnowColors.primaryText)

                    Text(recommendation.restaurantName)
                        .font(.subheadline)
                        .foregroundStyle(ChopnowColors.secondaryText)

                    HStack(spacing: 12) {
                        Text("UGX \(recommendation.price.formatted())")
                            .font(.system(size: 16, weight: .semibold))

                        Text("•")

                        Text("\(recommendation.estimatedDeliveryMinutes) min")
                            .foregroundStyle(ChopnowColors.secondaryText)
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 8) {
                        Image(systemName: "sparkles")
                            .foregroundStyle(ChopnowColors.accentGold)

                        Text("Why Chopnow picked this")
                            .font(.headline)
                    }

                    Text(recommendation.matchReason)
                        .font(.subheadline)
                        .foregroundStyle(ChopnowColors.secondaryText)
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                )
            }
            .padding(20)
        }
        .background(
            ChopnowColors.background
                .ignoresSafeArea()
        )
        .navigationTitle("Meal")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    RecommendationDetailView(
        recommendation: FoodRecommendation(
            mealName: "Grilled Chicken Bowl",
            restaurantName: "Fresh Bowl Kampala",
            price: 18_000,
            estimatedDeliveryMinutes: 28,
            matchReason: "Fits your lunch request and stays under your UGX 20k budget."
        )
    )
}
