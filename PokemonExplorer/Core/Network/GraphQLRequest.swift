//
//  GraphQLRequest.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct SearchPokemonSpeciesVariables: Encodable {
    let name: String
    let limit: Int
    let offset: Int
}

struct GraphQLRequest: Encodable {
    let query: String
    let variables: SearchPokemonSpeciesVariables
}
