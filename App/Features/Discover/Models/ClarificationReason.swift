//
//  ClarificationReason.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation

enum ClarificationReason: Equatable {
    case lowConfidence(field: String)
    case missingRequired(field: String)

    var question: String {
        switch self {

        case .lowConfidence(let field),
             .missingRequired(let field):

            switch field {

            case "budget":
                return "What budget should I work with?"

            case "peopleCount":
                return "How many people are you ordering for?"

            case "mealIntent":
                return "What kind of meal are you in the mood for?"

            default:
                return "Can you tell me a little more?"
            }
        }
    }
}
//the view model should know why the clarification is needed not just I need the clarification so it can as well expose the appropriate clarification question
