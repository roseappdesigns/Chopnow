//
//  MockInterpretationService.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import Foundation

struct MockInterpretationService: InterpretationService {

    func interpret(prompt: String) async throws -> InterpretedRequest {

        InterpretedRequest(
            mealIntent: InterpretedConstraint(
                value: "lunch",
                source: .aiInferred,
                confidence: 0.92
            ),
            budget: InterpretedConstraint(
                value: 20_000,
                source: .aiInferred,
                confidence: 0.90
            ),
            peopleCount: nil
        )
    }
}

