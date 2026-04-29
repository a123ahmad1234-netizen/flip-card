# flip card

An early-stage SwiftUI experiment for a card-flipping memory game. Defines a `Card` model and a `GameViewModel` that shuffles a hard-coded set of three pairs (apple / dog / star).

## Features
- `Card` struct with `id`, `content`, `isFaceUp`, `isMatched`
- `GameViewModel` (`ObservableObject`) that shuffles 6 cards (3 emoji pairs)
- A `flipCard` matching helper that flips cards and marks pairs as matched

This is an early SwiftUI learning sketch and is incomplete - the on-screen `ContentView` body is not implemented and `flipCard` is defined at file scope. The companion `FlashCards` project is the finished version of this idea.

## Tech
SwiftUI - iOS - Swift 5

## Run
Open `flip card.xcodeproj` in Xcode and run on the iOS simulator.
