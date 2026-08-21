//
//  InterpretationService.swift
//  Chopnow
//
//  Created by Rose Visuals on 21/08/2026.
//
import Foundation

protocol InterpretationService {
    func interpret(prompt: String) async throws -> InterpretedRequest
}
// this creates a boundary between the view model and whatever interprets the user's language
// async because interpretation will involve a network request
// throws because network/AI interpretation can fail, and we need to handle that rather than pretending AI always succeeds.
 
