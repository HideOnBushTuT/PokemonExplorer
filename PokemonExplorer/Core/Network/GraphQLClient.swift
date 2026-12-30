//
//  GraphQLClient.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct GraphQLClient {
    private func makeURLRequest(_ request: GraphQLRequest) throws -> URLRequest {
        let url = URL(string: "https://graphql.pokeapi.co/v1beta2")
        guard let url else {
            throw URLError(.badURL)
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.httpBody = try JSONEncoder().encode(request)
        return urlRequest
    }

    private func send(_ request: GraphQLRequest) async throws -> Data {
        let urlRequest = try makeURLRequest(request)
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return data
    }

    func execute(_ request: GraphQLRequest) async throws -> PokemonSpeciesData {
        let data = try await send(request)
        let response = try JSONDecoder().decode(GraphQLResponse.self, from: data)
        if let error = response.errors?.first {
            throw error
        }
        guard let result = response.data else {
            throw URLError(.cannotParseResponse)
        }
        return result
    }
}
