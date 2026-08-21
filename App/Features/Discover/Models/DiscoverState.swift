//
//  DiscoverState.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation

enum DiscoverState: Equatable {
    case idle
//    interpreting ownership
    case interpreting
    case clarifying
//    we seeking genuninety asin you say cheap, what budget should we work with?
    case failed(message: String)
    case recommendations
}
