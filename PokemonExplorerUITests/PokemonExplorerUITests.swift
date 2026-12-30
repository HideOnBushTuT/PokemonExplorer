//
//  PokemonExplorerUITests.swift
//  PokemonExplorerUITests
//
//  Created by Morty Cai on 2026/12/30.
//

import Testing
import XCUIAutomation

@MainActor
struct PokemonExplorerUITests {
    let app = XCUIApplication()

    init() {
        // UI tests must launch the application that they test.
        app.launch()
    }

    @Test func example() {
        // Use APIs like `#expect(...)` to check expected conditions.

        // XCUIAutomation Documentation
        // https://developer.apple.com/documentation/xcuiautomation

        // Swift Testing Documentation
        // https://developer.apple.com/documentation/testing
    }

}
