//
//  GraphQLClient.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import Foundation

struct GraphQLClient {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func execute<V: Encodable, T: Decodable>(_ request: GraphQLRequest<V>) async throws(NetworkError) -> T {
        let urlRequest = try makeURLRequest(request)
        let data = try await send(urlRequest)
        guard !Task.isCancelled else {
            throw .cancelled
        }
        let response: GraphQLResponse<T>
        do {
            response = try JSONDecoder().decode(GraphQLResponse<T>.self, from: data)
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

    private func makeURLRequest<V>(_ request: GraphQLRequest<V>) throws(NetworkError) -> URLRequest {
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

    private func send(_ request: URLRequest) async throws(NetworkError) -> Data {
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch is CancellationError {
            throw .cancelled
        } catch let error as URLError {
            guard error.code != .cancelled else {
                throw .cancelled
            }
            throw .transport(error)
        } catch {
            throw .unexpected(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw .invalidResponse
        }
        guard (200 ..< 300).contains(httpResponse.statusCode) else {
            throw .http(statusCode: httpResponse.statusCode)
        }
        return data
    }
}
