%%%
%%%   Name:               Core.oz
%%%
%%%   Started:            Sat Apr 12 10:07:59 2025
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
   Lisp at 'file:///home/slytobias/oz/modules/Lisp.ozf'
   Queue at 'file:///home/slytobias/oz/modules/Queue.ozf'

export
   Append1
   ApproximatelyEqual
   AsIf
   Assert
   AssertEqual
   BestWorstN
   BestWorst
   BestN
   Best
   WorstN
   Worst
   BinarySearch
   Cartesian
   DegreesToRadians
   FirstsRests
   Horners
   Mappend
   Maximum
   Minimum
   MostLeastN
   MostLeast
   MostN
   Most
   LeastN
   Least
   Pi
   RadiansToDegrees
   Shuffle
   Totally
   Uniform
   UniformI
   Inc
   Dec
   IsBetween
   InOrder
   EnclosedBy
   Compose
   Partial
   Conjoin
   Disjoin
   Equalelts
   
%   CompoundCompare
%   SortBy

define
   proc {Assert P Msg}
      if {Not P} then
         raise "Assertion failed: "#Msg end
      end
   end
   proc {AssertEqual P Q Msg}
      if P \= Q then
         raise "Assertion failed: "#P#" \\= "#Q#" "#Msg end
      end
   end
   fun {Totally Xs}
      {Lisp.notAny Xs Not}
   end
   fun {AsIf Xs}
      {Lisp.every Xs Not}
   end
   fun {Horners X Coefficients}
      {FoldL Coefficients fun {$ A B} A*X + B end 0}
   end
   fun {BinarySearch A Target Test}
      fun {Search Low High}
         if High < Low then
            ~(Low + 1)
         else
            Mid = (Low + High) div 2
            Current = {Array.get A Mid}
         in
            if {Test Current Target} then {Search Mid+1 High}
            elseif {Test Target Current} then {Search Low Mid-1}
            else Mid
            end
         end
      end
   in
      {Search 0 {Array.high A}}
   end

   local A = 333667 B = 213453321 M = 1000000000 in
      proc {NewRand ?Rand ?Init ?Max}
         X = {NewCell 0}
      in
         fun {Rand} X := (A*@X+B) mod M end
         proc {Init Seed} X := Seed end
         Max = M
      end
   end

   Rand
   Init
   MaxRand
   {NewRand Rand Init MaxRand}

   local FMax = {IntToFloat MaxRand} in
      fun {Uniform}
         {IntToFloat {Rand}} / FMax
      end
      fun {UniformI A B} % Both A and B inclusive
         A + {FloatToInt {Floor {Uniform}*{IntToFloat B-A+1}}}
      end
   end

   fun {Shuffle V}
      fun {Iter I}
         if I < 1 then V
         else
            J = {UniformI 0 I}
         in
            if I \= J then
               Temp = {Array.get V J}
            in
               {Array.put V J {Array.get V I}}
               {Array.put V I Temp}
            end
            {Iter I-1}
         end
      end
   in
      {Iter {Array.high V}}
   end

   %%    Optional Epsilon?!?
   fun {ApproximatelyEqual A B E}
      if {Lisp.zerop A} then {Abs B} =< E
      elseif {Lisp.zerop B} then {Abs A} =< E
      else {Abs (A - B)} =< E * {Abs A}
      end
   end

   Pi = 4.0 * {Atan 1.0}

   fun {DegreesToRadians Theta}
      Theta * Pi / 180.0
   end
   fun {RadiansToDegrees Theta}
      Theta * 180.0 / Pi
   end
   fun {Inc X}
      if {IsInt X} then X + 1
      else X + 1.0
      end
   end
   fun {Dec X}
      if {IsInt X} then X - 1
      else X - 1.0
      end
   end
   fun {IsBetween Y X Z}
      X =< Y andthen Y =< Z
   end
   fun {InOrder X Y Z}
      X < Y andthen Y < Z
   end
   fun {EnclosedBy Y X Z}
      X < Y andthen Y < Z
   end

   % fun {Compose Fs}
   %    case Fs
   %    of nil then Identity
   %    [] F|Fr then {FoldL Fr fun {$ F G} fun {$ X} {F {G X}} end end F}
   %    end
   % end
   fun {Compose F G}
      fun {$ X} {F {G X}} end
   end
   %%%
   %%%    Limited to only one fixed arg...
   %%%    
   % fun {Partial F Fixed}
   %    fun {$ X} {F Fixed X} end
   % end
   fun {Partial F Fixed}
      case {Procedure.arity F}
      of 2 then fun {$} {F Fixed} end
      [] 3 then fun {$ X} {F Fixed X} end
      [] 4 then fun {$ X Y} {F Fixed X Y} end
      [] 5 then fun {$ X Y Z} {F Fixed X Y Z} end
      else raise sorry("Can't deal") end
      end
   end

   fun {Conjoin Ps}
      fun {$ Args}
         {All Ps fun {$ P} {Lisp.apply P Args} end}
      end
   end
   
   fun {Disjoin Ps}
      fun {$ Args}
         {Some Ps fun {$ P} {Lisp.apply P Args} end}
      end
   end

   fun {Maximum X|Xs}
      {FoldL Xs Max X}
   end

   fun {Minimum X|Xs}
      {FoldL Xs Min X}
   end

   fun {Cartesian As Bs}
      fun {Iterate As Bs Result}
         case As
         of nil then Result
         [] A|As then {Iterate As Bs {Pair A Bs Result}}
         end
      end
      fun {Pair A Bs Result}
         case Bs
         of nil then Result
         [] B|Bs then {Pair A Bs [A B]|Result}
         end
      end
   in
      {Iterate As Bs nil}
   end

   fun {Extrema Seq Test Key}
      fun {Beats A B}
         {Test A B}
      end
      fun {CurrentEltScore X|_}
         [X {Key X}]
      end
      fun {StartNewQueue Value}
         {{Queue.makePersistentQueue} enqueue(Value $)}
      end
      fun {CollectElt Queue Elt}
         {Queue enqueue(Elt $)}
      end
      fun {FindExtrema Seq Winners Max Losers Min}
         case Seq
         of nil then [{Winners elements($)} Max {Losers elements($)} Min]
         [] _|Xr then
            [Elt Score] = {CurrentEltScore Seq}
         in
            {Lisp.apply FindExtrema Xr|{Append {UpdateWinners Elt Score Winners Max} {UpdateLosers Elt Score Losers Min}}}
         end
      end
      fun {UpdateWinners Elt Score Winners Max}
         if {Beats Score Max} then [{StartNewQueue Elt} Score]
         elseif {Beats Max Score} then [Winners Max]
         else [{CollectElt Winners Elt} Max]
         end
      end
      fun {UpdateLosers Elt Score Losers Min}
         if {Beats Min Score} then [{StartNewQueue Elt} Score]
         elseif {Beats Score Min} then [Losers Min]
         else [{CollectElt Losers Elt} Min]
         end
      end
   in
      case Seq
      of nil then [nil nil nil nil]
      else
         [Elt Score] = {CurrentEltScore Seq}
      in
         {FindExtrema {Lisp.rest Seq} {StartNewQueue Elt} Score {StartNewQueue Elt} Score}
      end
   end

   fun {MostLeastN Seq Key}
      {Extrema Seq Value.'>' Key}
   end
   fun {MostLeast Seq Key}
      [Winners Max Losers Min] = {MostLeastN Seq Key}
   in
      case Winners#Losers
      of nil#nil then [nil nil nil nil]
      [] (Winner|_)#(Loser|_) then [Winner Max Loser Min]
      end
   end
   fun {MostN Seq Key}
      [Winners Max _ _] = {MostLeastN Seq Key}
   in
      [Winners Max]
   end
   fun {Most Seq Key}
      [Winners Max _ _] = {MostLeastN Seq Key}
   in
      case Winners
      of nil then [nil nil]
      [] Winner|_ then [Winner Max]
      end
   end
   fun {LeastN Seq Key}
      [_ _ Losers Min] = {MostLeastN Seq Key}
   in
      [Losers Min]
   end
   fun {Least Seq Key}
      [_ _ Losers Min] = {MostLeastN Seq Key}
   in
      case Losers
      of nil then [nil nil]
      [] Loser|_ then [Loser Min]
      end
   end
   
   fun {BestWorstN Seq Test}
      [Winners _ Losers _] = {Extrema Seq Test Lisp.identity}
   in
      [Winners Losers]
   end
   fun {BestWorst Seq Test}
      case {BestWorstN Seq Test}
      of [nil nil] then [nil nil]
      [] [Winner|_ Loser|_] then [Winner Loser]
      end
   end
   fun {BestN Seq Test}
      [Winners _] = {BestWorstN Seq Test}
   in
      Winners
   end
   fun {Best Seq Test}
      [Winners _] = {BestWorstN Seq Test}
   in
      case Winners
      of nil then nil
      [] Winner|_ then Winner
      end
   end
   fun {WorstN Seq Test}
      [_ Losers] = {BestWorstN Seq Test}
   in
      Losers
   end
   fun {Worst Seq Test}
      [_ Losers] = {BestWorstN Seq Test}
   in
      case Losers
      of nil then nil
      [] Loser|_ then Loser
      end
   end

   fun {Append1 Xs Y}
      {Append Xs [Y]}
   end

   %%%
   %%%    AKA FlatMap
   %%%    
   fun {Mappend Xs P}
      {FoldR {Map Xs P} Append nil}
   end

   fun {Equalelts Xs Test Key}
      case Xs
      of nil then true
      [] X|Xr then {All Xr fun {$ Elt} {Test X {Key Elt}} end}
      end
   end

   proc {FirstsRests Ls ?Firsts ?Rests}
      proc {CollectHeadsTails Ls Heads Tails}
         case Ls
         of nil then
            Firsts = {Heads elements($)}
            Rests = {Tails elements($)}
         [] L|Lr then
            case L
            of H|T then
               case T
               of nil then {CollectHeads Lr {Heads enqueue(H $)}}
               else {CollectHeadsTails Lr {Heads enqueue(H $)} {Tails enqueue(T $)}}
               end
            else
               Firsts = nil
               Rests = nil
            end
         end
      end
      proc {CollectHeads Ls Heads}
         case Ls
         of nil then
            Firsts = {Heads elements($)}
            Rests = nil
         [] L|Lr then
            case L
            of H|_ then {CollectHeads Lr {Heads enqueue(H $)}}
            else
               Firsts = nil
               Rests = nil
            end
         end
      end
   in
      {CollectHeadsTails Ls {Queue.makePersistentQueue} {Queue.makePersistentQueue}}
   end
end
