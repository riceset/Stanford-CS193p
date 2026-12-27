import Foundation

@main
struct MemoryGameTests {
    static func main() {
        var game = MemoryGame(numberOfPairs: 3) { $0 }
        let cards = game.cards
        precondition(cards.count == 6 && Set(cards.map(\.id)).count == 6)
        for index in 0..<3 {
            precondition(cards.filter { $0.content == index }.count == 2)
        }
        print("PASS: paired content and unique stable identities")

        game.choose(cards[0])
        game.choose(cards[0])
        precondition(game.cards.filter(\.isFaceUp).count == 1)
        print("PASS: repeated selection is ignored")

        game.choose(cards[1])
        precondition(game.matchedPairs == 1 && game.cards[0].isMatched && game.cards[1].isMatched)
        print("PASS: two equal cards match")

        game.choose(cards[2])
        game.choose(cards[4])
        precondition(game.cards[2].isFaceUp && game.cards[4].isFaceUp)
        game.choose(cards[3])
        precondition(!game.cards[2].isFaceUp && !game.cards[4].isFaceUp && game.cards[3].isFaceUp)
        print("PASS: mismatched cards turn over on the next selection")

        game.choose(cards[0])
        precondition(game.matchedPairs == 1 && game.cards[3].isFaceUp)
        print("PASS: matched cards cannot be selected again")

        game.shuffle()
        precondition(Set(game.cards.map(\.id)) == Set(cards.map(\.id)) && game.matchedPairs == 1)
        print("PASS: shuffle preserves card identity and state")
        print("All 6 memory game regression tests passed.")
    }
}
