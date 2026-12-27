//
//  MemoryGame.swift
//  Memorize
//
//  Created by Komeno on 2024/06/24.
//

import Foundation

struct MemoryGame<CardContent: Equatable> {
    private(set) var cards: [Card]

    init(numberOfPairs: Int, makeCardContent: (Int) -> CardContent) {
        cards = (0..<numberOfPairs).flatMap { index in
            let content = makeCardContent(index)
            return [
                Card(id: 2 * index, content: content),
                Card(id: 2 * index + 1, content: content)
            ]
        }
    }

    mutating func choose(_ card: Card) {
        guard let index = cards.firstIndex(where: { $0.id == card.id }),
              !cards[index].isFaceUp, !cards[index].isMatched else { return }

        let open = cards.indices.filter {
            cards[$0].isFaceUp && !cards[$0].isMatched
        }
        if open.count == 2 {
            for previous in open { cards[previous].isFaceUp = false }
        } else if let previous = open.first,
                  cards[previous].content == cards[index].content {
            cards[previous].isMatched = true
            cards[index].isMatched = true
        }
        cards[index].isFaceUp = true
    }

    mutating func shuffle() {
        cards.shuffle()
    }

    var matchedPairs: Int {
        cards.filter(\.isMatched).count / 2
    }

    struct Card: Identifiable {
        let id: Int
        let content: CardContent
        fileprivate(set) var isFaceUp = false
        fileprivate(set) var isMatched = false
    }
}
