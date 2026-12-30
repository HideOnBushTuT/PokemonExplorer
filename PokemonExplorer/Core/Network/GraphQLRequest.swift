//
//  GraphQLRequest.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct GraphQLRequest<Variables: Encodable>: Encodable {
    let query: String
    let variables: Variables
}
