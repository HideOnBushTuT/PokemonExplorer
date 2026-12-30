//
//  GraphQLClient.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct GraphQLClient {
    private func makeURLRequest(_ request: GraphQLRequest) throws(NetworkError) -> URLRequest {
        let url = URL(string: "https://graphql.pokeapi.co/v1beta2")
        guard let url else {
            throw .invalidURL
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        do {
            urlRequest.httpBody = try JSONEncoder().encode(request)
        } catch let error as EncodingError {
            throw .encoding(error)
        } catch {
            throw .unexpected(error)
        }
        return urlRequest
    }

    private func send(_ request: GraphQLRequest) async throws(NetworkError) -> Data {
        let urlRequest = try makeURLRequest(request)
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: urlRequest)
        } catch is CancellationError {
            throw .cancelled
        } catch let error as URLError {
            throw .transport(error)
        } catch {
            throw .unexpected(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw .invalidResponse
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw .http(statusCode: httpResponse.statusCode)
        }
        return data
    }

    func execute(_ request: GraphQLRequest) async throws(NetworkError) -> PokemonSpeciesData {
        let data = try await send(request)
        let response: GraphQLResponse
        do {
            response = try JSONDecoder().decode(GraphQLResponse.self, from: data)
        } catch let error as DecodingError {
            throw .decoding(error)
        } catch {
            throw .unexpected(error)
        }
        if let error = response.errors {
            throw .graphQL(error)
        }
        guard let result = response.data else {
            throw .invalidResponse
        }
        return result
    }
}
