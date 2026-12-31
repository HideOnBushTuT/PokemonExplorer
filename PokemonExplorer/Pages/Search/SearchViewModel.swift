//
//  SearchViewModel.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/31.
//

import Foundation

@Observable
final class SearchViewModel {
    enum State {
        case idle
        case loading
        case loaded
        case empty
        case failed(message: String)

        var isLoading: Bool {
            switch self {
            case .loading: true
            default: false
            }
        }

        var isLoaded: Bool {
            switch self {
            case .loaded: true
            default: false
            }
        }
    }

    enum HasMore {
        case hasMore
        case loading
        case empty
    }

    var input = ""
    private(set) var state: State = .idle
    private(set) var results: [PokemonSpecies] = []
    private(set) var hasMore: HasMore = .empty
    private let client: GraphQLClient
    private let pageSize = 10
    private var submitteSearchKey = ""

    init(client: GraphQLClient) {
        self.client = client
    }

    private var keywoard: String {
        input.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var canSearch: Bool {
        !keywoard.isEmpty && !state.isLoading
    }

    func search() {
        guard canSearch else {
            return
        }
        submitteSearchKey = keywoard
        results.removeAll()
        hasMore = .hasMore
        loadPage()
    }

    func loadMorePokemon() {
        guard state.isLoaded, hasMore == .hasMore else {
            return
        }
        hasMore = .loading
        let variables = SearchPokemonSpeciesVariables(
            name: "%\(submitteSearchKey)%",
            limit: pageSize + 1,
            offset: results.count
        )
        let request = GraphQLRequest(query: SearchViewModel.query, variables: variables)
        Task {
            try? await Task.sleep(for: .seconds(1))
            do throws(NetworkError) {
                let data: PokemonSpeciesData = try await client.execute(request)
                results.append(contentsOf: data.pokemonspecies.prefix(pageSize))
                hasMore = data.pokemonspecies.count > pageSize ? .hasMore : .empty
                state = results.isEmpty ? .empty : .loaded
            } catch {
                hasMore = .empty
                state = .failed(message: error.localizedDescription)
            }
        }
    }

    private func loadPage() {
        state = .loading
        let variables = SearchPokemonSpeciesVariables(
            name: "%\(submitteSearchKey)%",
            limit: pageSize + 1,
            offset: results.count
        )
        let request = GraphQLRequest(query: SearchViewModel.query, variables: variables)

        Task {
            do throws(NetworkError) {
                let data: PokemonSpeciesData = try await client.execute(request)
                results.append(contentsOf: data.pokemonspecies.prefix(pageSize))
                hasMore = data.pokemonspecies.count > pageSize ? .hasMore : .empty
                state = results.isEmpty ? .empty : .loaded
            } catch {
                state = .failed(message: error.localizedDescription)
            }
        }
    }

    private static let query = """
    query Search($name: String!, $limit: Int!, $offset: Int!) {
      pokemonspecies(
        where: { name: { _ilike: $name } }
        order_by: { id: asc }
        limit: $limit
        offset: $offset
      ) {
        id
        name
        capture_rate
        color: pokemoncolor {
          name
        }
        pokemons(order_by: { id: asc }) {
          id
          name
          abilities: pokemonabilities(order_by: { slot: asc }) {
            ability {
              id
              name
            }
          }
        }
      }
    }
    """
}
