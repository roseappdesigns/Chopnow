//
//  InterpretedConstraint.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation

struct InterpretedConstraint<Value: Codable & Equatable>: Codable, Equatable {

    var value: Value
    var source: ConstraintSource
    var confidence: Double
}
//This gives every interpreted value three pieces of information:
// -value, source and confidence
