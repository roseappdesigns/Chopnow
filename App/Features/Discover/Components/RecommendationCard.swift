//
//  RecommendationCard.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import SwiftUI

struct RecommendationCard: View {

    let recommendation: FoodRecommendation
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: 14) {

                RoundedRectangle(cornerRadius: 18)
                    .fill(ChopnowColors.softOrange)
                    .frame(height: 150)
                    .overlay(
                        Image(systemName: "fork.knife")
                            .font(.system(size: 34))
                            .foregroundStyle(ChopnowColors.primaryOrange)
                    )

                VStack(alignment: .leading, spacing: 6) {

                    Text(recommendation.mealName)
                        .font(.headline)
                        .foregroundStyle(ChopnowColors.primaryText)

                    Text(recommendation.restaurantName)
                        .font(.subheadline)
                        .foregroundStyle(ChopnowColors.secondaryText)

                    HStack(spacing: 12) {

                        Text("UGX \(recommendation.price.formatted())")
                            .font(.system(size: 15, weight: .semibold))

                        Text("•")

                        Text("\(recommendation.estimatedDeliveryMinutes) min")
                            .font(.subheadline)
                            .foregroundStyle(ChopnowColors.secondaryText)
                    }

                    HStack(alignment: .top, spacing: 8) {

                        Image(systemName: "sparkles")
                            .foregroundStyle(ChopnowColors.accentGold)

                        Text(recommendation.matchReason)
                            .font(.footnote)
                            .foregroundStyle(ChopnowColors.secondaryText)
                    }
                    .padding(.top, 6)
                }
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 22)
                    .fill(Color.white)
                    .shadow(
                        color: .black.opacity(0.06),
                        radius: 12,
                        y: 4
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
// its its own component cause discover view should orchestarte state not long lines of code
// this only knows i was selected
