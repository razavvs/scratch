// Write a function that returns an array containing a full deck of cards, 
// with one card of each combination of rank and suit.

import Foundation    


enum Rank: Int {
	case one = 1 
	case two, three, four, five, six, seven, eight, nine, ten, eleven, twelve, thirteen 
	
	func description() -> String {
		switch self {
		case .one: return "ace"
		case .eleven: return "jack"
		case .twelve: return "queen"
		case .thirteen: return "king"
		default: return String(rawValue)
	}
	}
}

var suits = ["hearts", "diamonds", "clubs", "spades"]

enum Suit: Int {
	case hearts, diamonds, clubs, spades

	func description() -> String {
		return suits[rawValue]
	}
}

class Card {
	var rank: Rank
	var suit: Suit 


	init(rank: Rank, suit: Suit) {
		self.rank = rank 
		self.suit = suit 
	}

	func description() -> String {
		let rank_string = self.rank.description()
		let suit_string = self.suit.description()
		let message = "\(rank_string.capitalized) of \(suit_string.capitalized)"
		return message
	}
}


for suit in 0..<4 {
	for rank in 1..<14 {
		let card_rank = Rank(rawValue: rank)!
		let card_suit = Suit(rawValue: suit)!
		let card = Card(rank: card_rank, suit: card_suit)
		print(card.description())
	}
	print("\n")
}


