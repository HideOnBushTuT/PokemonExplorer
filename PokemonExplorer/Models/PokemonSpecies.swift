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

#if DEBUG
    extension PokemonSpecies {
        static let mockData: [PokemonSpecies] = [
            .init(id: 1, name: "bulbasaur", captureRate: 45),
            .init(id: 2, name: "ivysaur", captureRate: 45),
            .init(id: 3, name: "venusaur", captureRate: 45),
            .init(id: 4, name: "charmander", captureRate: 45),
            .init(id: 5, name: "charmeleon", captureRate: 45),
            .init(id: 6, name: "charizard", captureRate: 45),
            .init(id: 7, name: "squirtle", captureRate: 45),
            .init(id: 8, name: "wartortle", captureRate: 45),
            .init(id: 9, name: "blastoise", captureRate: 45),
            .init(id: 10, name: "caterpie", captureRate: 255),
            .init(id: 11, name: "metapod", captureRate: 120),
            .init(id: 12, name: "butterfree", captureRate: 45),
            .init(id: 25, name: "pikachu", captureRate: 190),
            .init(id: 26, name: "raichu", captureRate: 75),
            .init(id: 150, name: "mewtwo", captureRate: 3),
        ]
    }
#endif
