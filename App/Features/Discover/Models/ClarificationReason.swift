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
}
//the view model should know why the clarification is needed not just I need the clarification
