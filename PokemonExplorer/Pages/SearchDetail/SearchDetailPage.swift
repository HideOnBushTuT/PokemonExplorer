//
//  SearchDetailPage.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/31.
//

import SwiftUI

struct SearchDetailPage: View {
    let pokemon: Pokemon
    @State private var isLaoding = false

    var body: some View {
        VStack {
            switch isLaoding {
            case true:
                ProgressView("Loading")
            case false:
                List {
                    Section {
                        switch pokemon.abilities.isEmpty {
                        case true:
                            Text("Opus")
                                .font(.title)
                                .foregroundStyle(.secondary)
                        case false:
                            ForEach(pokemon.abilities.map(\.ability)) { ability in
                                HStack {
                                    Text(pokemon.name)
                                    Spacer()
                                    Text(ability.name)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
                .navigationTitle(pokemon.name)
            }
        }
        .task {
            isLaoding = true
            defer { isLaoding = false }
            try? await Task.sleep(for: .seconds(1))
        }
    }
}

#Preview {
    let pokemon = Pokemon(
        id: 26,
        name: "raichu",
        abilities: [
            .init(ability: .init(id: 9, name: "static")),
            .init(ability: .init(id: 31, name: "lightning-rod")),
        ]
    )
    NavigationStack {
        SearchDetailPage(pokemon: pokemon)
    }
}
