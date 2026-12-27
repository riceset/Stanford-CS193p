//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by Komeno on 2024/06/24.
//

import SwiftUI

@MainActor
final class EmojiMemoryGame: ObservableObject {
    private static let emojis = ["🇰🇵", "🇯🇵", "🇺🇸", "🇷🇺", "🇹🇼", "🇰🇷", "🇪🇸", "🇧🇷", "🇫🇷"]
    @Published private var model: MemoryGame<String>

    init(shuffled: Bool = true) {
        model = Self.makeModel(shuffled: shuffled)
    }

    private static func makeModel(shuffled: Bool) -> MemoryGame<String> {
        var game = MemoryGame(numberOfPairs: emojis.count) { emojis[$0] }
        if shuffled { game.shuffle() }
        return game
    }

    var cards: [MemoryGame<String>.Card] { model.cards }
    var matchedPairs: Int { model.matchedPairs }
    var pairCount: Int { cards.count / 2 }

    func choose(_ card: MemoryGame<String>.Card) {
        model.choose(card)
    }

    func newGame() {
        model = Self.makeModel(shuffled: true)
    }
}
