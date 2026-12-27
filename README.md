<h1 align="center">Stanford CS193p</h1>

<p align="center"><b><i>Swift and SwiftUI coursework from Stanford's iOS development course.</i></b></p>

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
> The checked-in project is incomplete: the `EmojiMemoryGame` class is commented out, and the app and preview still call `ContentView()` without the required view model. It is preserved as coursework, not a buildable release. No simulated app screenshot is used.

Course: [Developing Applications for iOS using SwiftUI](https://cs193p.sites.stanford.edu/). Please follow the course's academic integrity and attribution rules.
