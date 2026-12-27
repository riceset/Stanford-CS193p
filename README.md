<h1 align="center">Stanford CS193p</h1>

<p align="center"><b><i>Swift and SwiftUI coursework from Stanford's iOS development course.</i></b></p>

<p align="center"><img src="docs/assets/memorize-mockup.png" alt="Memorize game board with matched and revealed cards" width="393"></p>

*Actual SwiftUI game board rendered from the working model in [PR #2](https://github.com/riceset/Stanford-CS193p/pull/2), at phone dimensions and presented in an iPhone-style Figma mockup. This is a SwiftUI render, not an iOS Simulator screenshot. The original coursework on main remains incomplete until the PR is merged.*


## Memorize

[Memorize](Memorize/) is an unfinished emoji-card exercise exploring SwiftUI view composition, state management and a generic game model.

### Card interaction

Each card manages its face-up state with `@State` and switches between an orange card back and its emoji content on tap. Excerpt from [ContentView.swift](Memorize/Memorize/ContentView.swift):

```swift
struct CardView: View {
    let content: String
    @State private var isFaceUp = false

    var body: some View {
        ZStack {
            let base = RoundedRectangle(cornerRadius: 12)
            Group {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(content).font(.largeTitle)
            }
            .opacity(isFaceUp ? 1 : 0)
            base.fill()
                .opacity(isFaceUp ? 0 : 1)
        }
        .onTapGesture {
            isFaceUp.toggle()
        }
    }
}
```

## Open the source

```sh
git clone https://github.com/riceset/Stanford-CS193p.git
cd Stanford-CS193p
open Memorize/Memorize.xcodeproj
```

> [!NOTE]
> The checked-in project is incomplete: the `EmojiMemoryGame` class is commented out, and the app and preview still call `ContentView()` without the required view model. It is preserved as coursework, not a buildable release. See the linked PR above for the corrected source and genuine SwiftUI render.

## Corrected model verification

![Six passing model regression tests](docs/assets/model-tests.png)

Course: [Developing Applications for iOS using SwiftUI](https://cs193p.sites.stanford.edu/). Please follow the course's academic integrity and attribution rules.
