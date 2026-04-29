//
//  ContentView.swift
//  flip card
//
//  Created by Ahmad alali on 04/03/1447 AH.
//

import SwiftUI
struct Card: Identifiable {
    let id = UUID()
    let content: String
    var isFaceUp = false
    var isMatched = false
}
class GameViewModel: ObservableObject {
    @Published var cards: [Card]
    private var indexOfFaceUpCard: Int?

    init() {
        let contents = ["🍎", "🍎", "🐶", "🐶", "⭐️", "⭐️"]
        cards = contents.shuffled().map { Card(content: $0) }
    }

}

func flipCard(_ card: Card) {
        if let index = cards.firstIndex(where: { $0.id == card.id }),
           !cards[index].isFaceUp,
           !cards[index].isMatched {
            
            if let matchIndex = indexOfFaceUpCard {
                // second card flipped → check match
                if cards[matchIndex].content == cards[index].content {
                    cards[matchIndex].isMatched = true
                    cards[index].isMatched = true
                }
                indexOfFaceUpCard = nil
            } else {
                // first card flipped
                for i in cards.indices {
                    cards[i].isFaceUp = false
                }
                indexOfFaceUpCard = index
            }
            
            cards[index].isFaceUp.toggle()
        }
    }

#Preview {
    ContentView()
    
  
}
