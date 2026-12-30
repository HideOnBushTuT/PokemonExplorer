//
//  SearchViewModel.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/31.
//

import Foundation

@Observable
final class SearchViewModel {
    enum State {
        case idle
        case loading
        case loaded
        case empty
        case failed
    }
    
    var input = ""
    private(set) var state: State = .idle
    private(set) var results: [PokemonSpecies] = []
    
    
}
