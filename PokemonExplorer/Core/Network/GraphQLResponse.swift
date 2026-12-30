//
//  GraphQLResponse.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct GraphQLResponse: Decodable {
    let data: PokemonSpeciesData?
    let errors: [GraphQLError]?
}

struct GraphQLError: Error, Decodable {
    let message: String
}
