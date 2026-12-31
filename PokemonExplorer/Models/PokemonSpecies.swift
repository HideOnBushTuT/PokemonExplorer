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
    let color: PokemonColor?
    let pokemons: [Pokemon]

    enum CodingKeys: String, CodingKey {
        case id, name, color, pokemons
        case captureRate = "capture_rate"
    }
}

struct PokemonColor: Decodable {
    let name: String
}

struct Pokemon: Decodable, Identifiable {
    let id: Int
    let name: String
    let abilities: [PokemonAbility]
}

struct PokemonAbility: Decodable {
    let ability: Ability
}

struct Ability: Decodable, Identifiable {
    let id: Int
    let name: String
}
