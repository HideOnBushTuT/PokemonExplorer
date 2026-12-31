//
//  PokemonSpecies.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct PokemonSpeciesData: Decodable {
    let pokemonspecies: [PokemonSpecies]
}

struct PokemonSpecies: Decodable, Identifiable {
    let id: Int
    let name: String
    let captureRate: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case captureRate = "capture_rate"
    }
}
