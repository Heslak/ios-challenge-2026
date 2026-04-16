//
//  BreedsListStateView.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import Foundation
import NetworkLayer

enum BreedsListStateView {
    case didAppear
    case loading
    case error(error: String)
    case empty
    case loaded(breedsList: [Breed])
}

extension BreedsListStateView: Equatable {
    static func == (lhs: BreedsListStateView, rhs: BreedsListStateView) -> Bool {
        switch (lhs, rhs) {
        case (.didAppear, .didAppear), (.loading, .loading), (.error, .error), (.empty, .empty):
            return true
        case (.loaded(let breedsList), .loaded(let otherBreedsList)):
            return breedsList == otherBreedsList
        default:
            return false
        }
    }
}
