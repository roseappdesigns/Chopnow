//
//  DiscoverSession.swift
//  Chopnow
//
//  Created by Rose Visuals on 22/08/2026.
//
import Foundation

struct DiscoverSession: Identifiable, Equatable {

    let id: UUID
    let originalPrompt: String

    var interpretedRequest: InterpretedRequest
    var recommendations: [FoodRecommendation]

    let createdAt: Date
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        originalPrompt: String,
        interpretedRequest: InterpretedRequest,
        recommendations: [FoodRecommendation] = [],
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.originalPrompt = originalPrompt
        self.interpretedRequest = interpretedRequest
        self.recommendations = recommendations
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
