%%%
%%%   Name:               Cards.oz
%%%
%%%   Started:            Wed May 21 19:45:57 2025
%%%   Modifications:
%%%
%%%   Purpose:
%%%
%%%
%%%
%%%   Calling Sequence:
%%%
%%%
%%%   Inputs:
%%%
%%%   Outputs:
%%%
%%%   Example:
%%%
%%%   Notes:
%%%
%%%

functor
import
   System
   Lisp at 'file:///home/slytobias/oz/modules/Lisp.ozf'
   Vector at 'file:///home/slytobias/oz/modules/Vector.ozf'
   Queue at 'file:///home/slytobias/oz/modules/Queue.ozf'
export
   MakeCard
   MakeDeck

define
   Ranks = ['Ace' 2 3 4 5 6 7 8 9 10 'Jack' 'Queen' 'King']
   Suits = [clubs diamonds hearts spades]
   Labels = [[clubs 'C'] [diamonds 'D'] [hearts 'H'] [spades 'S']]
   class Card
      attr rank suit faceUp
      meth init(rank:Rank suit:Suit)
         if {Member Rank Ranks} then
            if {Member Suit Suits} then
               rank := Rank
               suit := Suit
               faceUp := false
            else
               raise 'Invalid suit' end
            end
         else
            raise 'Invalid rank' end
         end
      end
      meth value($)
         {Lisp.position @rank Ranks} + 1
      end
      meth rank($)
         @rank
      end
      meth suit($)
         @suit
      end
      meth rankLessThan(C $)
         {Lisp.position @rank Ranks} < {Lisp.position {C rank($)} Ranks}
      end
      meth suitLessThan(C $)
         {Lisp.position @suit Suits} < {Lisp.position {C suit($)} Suits}
      end
      meth equal(C $)
         @rank == {C rank($)} andthen @suit == {C suit($)}
      end
      meth label($)
         {Lisp.second {Lisp.assoc @suit Labels}}
      end
      meth isFaceUp($)
         @faceUp
      end
      meth turn
         faceUp := {Not @faceUp}
      end
      meth turnUp
         faceUp := true
      end
      meth turnDown
         faceUp := false
      end
      meth print
         {System.showInfo "<"#@rank#" of "#{self label($)}#">"}
      end
   end
   class Hand
      attr cards
      meth init
         cards := {Vector.makeVector 10}
      end
      meth cards($)
         @cards
      end
      meth count($)
         {@cards size($)}
      end
      meth turnUp
         for I in 0..{self count($)}-1 do
            {{@cards elt(I $)} turnUp}
         end
      end
      meth turnDown
         for I in 0..{self count($)}-1 do
            {{@cards elt(I $)} turnDown}
         end
      end
      meth add(C $)
         {@cards add(C)}
         C
      end
      meth insert(I C)
         {@cards insert(I C)}
      end
      meth discardAt(I)
         {@cards delete(I)}
      end
      meth nth(N $)
         {@cards elt(N $)}
      end
      meth first($)
         {self nth(0 $)}
      end
      meth last($)
         {self nth({self count($)}-1 $)}
      end
   end
   class Deck
      attr cards count
      meth init
         {self populate}
         {self shuffle}
      end
      meth populate
         fun {Enqueue Q L}
            case L
            of nil then Q
            [] H|T then {Enqueue {Q enqueue(H $)} T}
            end
         end
      in
         cards := {Enqueue {Queue.makePersistentQueue}
                   for Suit in Suits collect:C do
                      for Rank in Ranks do
                         {C {New Card init(rank:Rank suit:Suit)}}
                      end
                   end}
         count := {@cards size($)}
      end
      meth shuffle
         fun {Enqueue Q V I}
            if I == {V size($)} then Q
            else {Enqueue {Q enqueue({V elt(I $)} $)} V I+1}
            end
         end
         Cards = {Vector.makeVector @count}
      in
         for C in {@cards elements($)} do
            {Cards add(C)}
         end
         {Cards shuffle}
         cards := {Enqueue {Queue.makePersistentQueue} Cards 0}
      end
      meth count($) % Number of cards in full deck
         @count
      end
      meth deal(N $)
         if {self isEmpty($)} then
            raise 'Deck is empty!' end
         else
            H = {New Hand init}
         in
            for I in 1..N do
               C = {H add({@cards front($)} $)}   % ??????????????
            in
               cards := {@cards dequeue($)}
            end
            H
         end
      end
      meth hit(H $)
         if {self isEmpty($)} then
            raise 'Deck is empty!' end
         else
            C = {@cards front($)}
         in
            cards := {@cards dequeue($)}
            {H add(C $)}
         end
      end
      meth remaining($)
         {@cards size($)}
      end
      meth isEmpty($)
         {self remaining($)} == 0
      end
      meth refill
         if {self isEmpty($)} then
            {self populate}
            {self shuffle}
         else
            raise "Deck is not empty." end
         end
      end
      
            
   end

   fun {MakeCard R S}
      {New Card init(rank:R suit:S)}
   end
   fun {MakeDeck}
      {New Deck init}
   end
end
