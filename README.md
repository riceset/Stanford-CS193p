<h1 align="center">Stanford CS193p</h1>

<p align="center"><b><i>Swift and SwiftUI coursework from Stanford's iOS development course.</i></b></p>

## Memorize

[Memorize](Memorize/) is an emoji matching game exploring model-view-viewmodel architecture, generic types, card identity, SwiftUI state management and adaptive layouts.

<p align="center">
  <img src="docs/assets/memorize-mockup.png" alt="Memorize game board with one matched pair and two revealed cards" width="393"/>
</p>

*Actual SwiftUI view rendered with ImageRenderer at phone dimensions, using the game's model, presented in an iPhone-style Figma mockup. This is a macOS render, not an iOS Simulator screenshot.*

## Run the app

```sh
git clone https://github.com/riceset/Stanford-CS193p.git
cd Stanford-CS193p
open Memorize/Memorize.xcodeproj
```

Select an iOS simulator in Xcode and run the Memorize scheme (iOS 17.5 or later).

## Corrections

The original project had an uninitialized generic game model, a commented-out view model and app/preview initializers that did not supply the required model.

- [MemoryGame.swift](Memorize/Memorize/MemoryGame.swift): create pairs with stable identities, implement matching and mismatching, prevent repeat selections, and preserve matched pairs when shuffling.
- [EmojiMemoryGame.swift](Memorize/Memorize/EmojiMemoryGame.swift): expose the model through an observable view model and support choosing cards and starting a new shuffled game.
- [ContentView.swift](Memorize/Memorize/ContentView.swift): render the model's actual cards instead of independently flipping static emojis.
- [MemorizeApp.swift](Memorize/Memorize/MemorizeApp.swift): own the view model with `@StateObject` and inject it into the view; the preview also supplies a model.

### Model example

```swift
var game = MemoryGame(numberOfPairs: 3) { $0 }
let cards = game.cards
game.choose(cards[0])
game.choose(cards[1])

assert(game.matchedPairs == 1)
assert(game.cards[0].isMatched && game.cards[1].isMatched)
```

The view observes the model rather than maintaining a separate face-up state on each card.

## Verification

```sh
sh tests/test-model.sh
```

![Actual model regression test output](docs/assets/model-tests.png)

*Actual Swift test output rendered as a PNG.*

All six model regression checks passed. All four app source files were type-checked and linked into an ARM64 iOS Simulator executable (iOS 17.5 deployment target, Xcode 27.2 SDK). The game board was rendered from the real SwiftUI view with a controlled model state on macOS. Full Xcode project execution and interactive iOS Simulator behavior were not verified in the restricted environment.

Course: [Developing Applications for iOS using SwiftUI](https://cs193p.sites.stanford.edu/). Please follow the course's academic integrity and attribution rules.
