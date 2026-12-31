//
//  SearchView.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/31.
//

import SwiftUI

struct SearchView: View {
    @FocusState private var isFocused: Bool
    @State private var viewModel = SearchViewModel(client: GraphQLClient())

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                TextField("Search the pokemon you want", text: $viewModel.input)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($isFocused)
                    .submitLabel(.search)
                    .onSubmit(viewModel.search)
                Button("Search", action: viewModel.search)
                    .buttonStyle(.bordered)
                    .disabled(!viewModel.canSearch)
            }
            .padding(.horizontal)
            switch viewModel.state {
            case .empty:
                ContentUnavailableView(
                    "Not Found",
                    systemImage: "magnifyingglass",
                    description: Text("Please enter other name")
                )
            case let .failed(message):
                ContentUnavailableView(
                    "Error",
                    systemImage: "exclamationmark.magnifyingglass",
                    description: Text(message)
                )
            case .idle:
                ContentUnavailableView("What do u want to search ?", systemImage: "person.crop.circle.badge.magnifyingglass")
            case .loading:
                VStack {
                    ProgressView("Loading...")
                }
                .frame(maxHeight: .infinity)
            case .loaded:
                List {
                    ForEach(viewModel.results) { pokemon in
                        VStack(alignment: .leading) {
                            Text(pokemon.name)
                                .font(.headline)
                            if let captureRate = pokemon.captureRate {
                                Text("Catpture Rate: \(captureRate)")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    switch viewModel.hasMore {
                    case .empty: EmptyView()
                    case .hasMore:
                        HStack {
                            Spacer()
                            Button("Load More") {
                                viewModel.loadMorePokemon()
                            }
                            .buttonStyle(.bordered)
                            Spacer()
                        }
                    case .loading:
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                    }
                }
                .listStyle(.plain)
                .scrollDismissesKeyboard(.immediately)
            }
        }
        .navigationTitle("Pokemon Page")
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
}
