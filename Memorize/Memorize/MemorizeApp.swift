//
//  MemorizeApp.swift
//  Memorize
//
//  Created by Komeno on 2024/06/11.
//

import SwiftUI

@main
struct MemorizeApp: App {
    @StateObject private var viewModel = EmojiMemoryGame()

    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel)
        }
    }
}
