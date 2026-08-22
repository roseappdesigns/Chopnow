//
//  MockRefinementService.swift
//  Chopnow
//
//  Created by Rose Visuals on 22/08/2026.
//
import Foundation

struct MockRefinementService: RefinementService {

    func refine(
        request: RefinementRequest
    ) async throws -> InterpretedRequest {

        var updatedRequest = request.currentRequest
        let message = request.message.lowercased()

        // MARK: - Exclusions

        if message.contains("no chicken") {
            updatedRequest.exclusions.append(
                InterpretedConstraint(
                    value: "chicken",
                    source: .user,
                    confidence: 1.0
                )
            )
        }

        // MARK: - Budget

        if message.contains("under 15k") {
            updatedRequest.budget = InterpretedConstraint(
                value: 15_000,
                source: .user,
                confidence: 1.0
            )
        }

        if message.contains("under 20k") {
            updatedRequest.budget = InterpretedConstraint(
                value: 20_000,
                source: .user,
                confidence: 1.0
            )
        }

        if message.contains("under 30k") {
            updatedRequest.budget = InterpretedConstraint(
                value: 30_000,
                source: .user,
                confidence: 1.0
            )
        }

        // MARK: - People Count

        if message.contains("for two") ||
            message.contains("for 2") {

            updatedRequest.peopleCount = InterpretedConstraint(
                value: 2,
                source: .user,
                confidence: 1.0
            )
        }

        if message.contains("for three") ||
            message.contains("for 3") {

            updatedRequest.peopleCount = InterpretedConstraint(
                value: 3,
                source: .user,
                confidence: 1.0
            )
        }

        // MARK: - Meal Intent

        if message.contains("dinner") {
            updatedRequest.mealIntent = InterpretedConstraint(
                value: "dinner",
                source: .user,
                confidence: 1.0
            )
        }

        if message.contains("lunch") {
            updatedRequest.mealIntent = InterpretedConstraint(
                value: "lunch",
                source: .user,
                confidence: 1.0
            )
        }

        return updatedRequest
    }
}
// it proves that refinement can change the existing structured request without rebuilding everything from scratch
// This lets us test that refinements update specific constraints without destroying the others.
