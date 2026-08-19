//
//  InterpretedRequest.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation

struct InterpretedRequest: Codable, Equatable {

    var mealIntent: InterpretedConstraint<String>?
//    what they want, "lunch","pizza"
    var budget: InterpretedConstraint<Int>?
//    a structured number not "20k"
    var peopleCount: InterpretedConstraint<Int>?
// for recommendations and portions
    var dietaryPreferences: [
            InterpretedConstraint<String>
        ] = []
//    things like vegeterian, low sugar, low carbohydrates
    var exclusions: [
            InterpretedConstraint<String>
        ] = []
//   things like no fried food, no peanuts for allergy or weight loss
    
}
