//
//  InterpretationPolicy.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation

struct InterpretationPolicy {

    let minimumConfidence: Double

    init(minimumConfidence: Double = 0.70) {
        self.minimumConfidence = minimumConfidence
    }

    func evaluate(
        request: InterpretedRequest
    ) -> ClarificationDecision {

        if let budget = request.budget,
           budget.source == .aiInferred,
           budget.confidence < minimumConfidence {
            return .clarify(
                .lowConfidence(field: "budget")
            )
        }

        if let peopleCount = request.peopleCount,
           peopleCount.source == .aiInferred,
           peopleCount.confidence < minimumConfidence {
            return .clarify(
                .lowConfidence(field: "peopleCount")
            )
        }

        if let mealIntent = request.mealIntent,
           mealIntent.source == .aiInferred,
           mealIntent.confidence < minimumConfidence {
            return .clarify(
                .lowConfidence(field: "mealIntent")
            )
        }

        return .proceed
    }
}
