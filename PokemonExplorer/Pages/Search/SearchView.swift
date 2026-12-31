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
            .padding()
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
                    ForEach(viewModel.results) { species in
                        Section {
                            VStack(alignment: .leading) {
                                Text(species.name)
                                    .font(.headline)
                                if let captureRate = species.captureRate {
                                    Text("Catpture Rate: \(captureRate)")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            ForEach(species.pokemons) { pokemon in
                                NavigationLink {
                                    SearchDetailPage(pokemon: pokemon)
                                } label: {
                                    Text(pokemon.name)
                                }
                            }
                        }
                        .listRowBackground(backgroundColor(for: species.color?.name))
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
                .listStyle(.insetGrouped)
                .scrollDismissesKeyboard(.immediately)
            }
        }
        .navigationTitle("Pokemon Page")
    }

    private func backgroundColor(for name: String?) -> Color {
        switch name {
        case "black": .black
        case "blue": .blue
        case "brown": .brown
        case "gray": .gray
        case "green": .green
        case "pink": .pink
        case "purple": .purple
        case "red": .red
        case "white": .white
        case "yellow": .yellow
        default: .secondary
        }
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
}
