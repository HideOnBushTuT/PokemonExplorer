//
//  WelcomePage.swift
//  PokemonExplorer
//
//  Created by Morty Cai on 2026/12/31.
//

import SwiftUI

struct WelcomePage: View {
    let continueAction: () -> Void
    var body: some View {
        VStack {
            Spacer()
            VStack {
                Text("Welcome...")
                    .font(.title)
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.indigo, .yellow)
                    .symbolEffect(
                        .breathe,
                        options: .speed(0.7),
                        isActive: true
                    )
            }
            Spacer()
            Button(action: {
                continueAction()
            }, label: {
                Text("Continue")
                    .frame(maxWidth: .infinity)
            })
            .buttonStyle(.borderedProminent)
            .padding()
        }
        .safeAreaPadding()
    }
}

#Preview {
    WelcomePage {}
}
