//
//  ConstraintSource.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation

enum ConstraintSource: String, Codable, Equatable {
    case user
    case aiInferred
    case systemDefault
}
//added codable because the constraints will eventually be persisted as part of the restored Dsicover session
