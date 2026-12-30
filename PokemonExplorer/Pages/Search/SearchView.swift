//
//  SearchView.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/31.
//

import SwiftUI

struct SearchView: View {
    @State private var input = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack {
            HStack {
                TextField("Search the pokemon you want", text: $input)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($isFocused)
                    .submitLabel(.search)
                    .onSubmit(search)
                Button("Search", action: search)
                    .buttonStyle(.bordered)
                    .disabled(input.isEmpty)
            }
            .padding()
            Spacer()
        }
        .navigationTitle("Pokemon Page")
    }
    
    private func search() {
        guard !input.isEmpty else { return }
        withAnimation {
            isFocused = false
        }
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
}
