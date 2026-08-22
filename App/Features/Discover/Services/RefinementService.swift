//
//  RefinementService.swift
//  Chopnow
//
//  Created by Rose Visuals on 22/08/2026.
//
import Foundation

protocol RefinementService {
    func refine(
        request: RefinementRequest
    ) async throws -> InterpretedRequest
}
// existing InterpretedRequest & user's refinement message = updated InterpretedRequest
