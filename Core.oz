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

export
   Assert
   AssertEqual
   Totally
   AsIf
   Horners
   BinarySearch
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
end
