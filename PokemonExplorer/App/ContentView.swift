//
//  ContentView.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/30.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("shouldShowWelcome")
    private var shouldShowWelcome = true
    var body: some View {
        NavigationStack {
            SearchView()
        }
        .sheet(isPresented: $shouldShowWelcome) {
            WelcomePage {
                shouldShowWelcome = false
            }
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
            .interactiveDismissDisabled()
        }
    }
}

#Preview {
    ContentView()
}
