//
//  NetworkError.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case encoding(EncodingError)
    case decoding(DecodingError)
    case transport(URLError)
    case http(statusCode: Int)
    case graphQL([GraphQLError])
    case unexpected(any Error)
    case cancelled
}
