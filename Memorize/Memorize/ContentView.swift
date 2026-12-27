//
//  ContentView.swift
//  Memorize
//
//  Created by Komeno on 2024/06/11.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: EmojiMemoryGame

    var body: some View {
        ScrollView {
            gameBoard
                .padding()
        }
    }

    var gameBoard: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Memorize")
                    .font(.largeTitle.bold())
                Text("\(viewModel.matchedPairs) of \(viewModel.pairCount) pairs matched")
                    .foregroundStyle(.secondary)
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 72), spacing: 8)], spacing: 8) {
                ForEach(viewModel.cards) { card in
                    Button {
                        viewModel.choose(card)
                    } label: {
                        CardView(card: card)
                            .aspectRatio(2/3, contentMode: .fit)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(card.isFaceUp ? card.content : "Hidden card")
                    .accessibilityValue(card.isMatched ? "Matched" : "")
                    .disabled(card.isMatched)
                }
            }
            .foregroundStyle(.orange)
            Button("New Game") {
                viewModel.newGame()
            }
            .buttonStyle(.borderedProminent)
            .tint(.orange)
            .frame(maxWidth: .infinity)
        }
    }
}

struct CardView: View {
    let card: MemoryGame<String>.Card

    var body: some View {
        let base = RoundedRectangle(cornerRadius: 12)
        ZStack {
            if card.isFaceUp {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(card.content)
                    .font(.largeTitle)
                if card.isMatched {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.caption)
                        .foregroundStyle(.green)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                        .padding(6)
                }
            } else {
                base.fill()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView(viewModel: EmojiMemoryGame())
    }
}
