//
//  DiscoverViewModel.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import Foundation
import Combine
// Combine was added because ObservableObject and Published come from it

@MainActor
final class DiscoverViewModel: ObservableObject {

    @Published private(set) var state: DiscoverState = .idle
//    The view can observe the state from the above thus cannot change it directly
    @Published var prompt: String = ""
//    Raw text the user typed (it remains for correction and persistence)

    func submitPrompt() {
        let trimmedPrompt = prompt.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedPrompt.isEmpty else { return }

        state = .interpreting
    }
}
