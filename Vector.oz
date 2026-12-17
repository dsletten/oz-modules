%%%
%%%   Name:               Vector.oz
%%%
%%%   Started:            Sat Mar 29 03:47:54 2025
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
   Core at 'file:///home/slytobias/oz/modules/Core.ozf'
export
   MakeVector

define
   class Vector
      attr store fillPointer:0
      meth init(size:Size<=20)
         store := {NewArray 0 Size-1 0}
      end
      %%%
      %%%    This mirrors behavior of AREF. "Inactive" elts (beyond fill pointer)
      %%%    can be written/read.
      %%%    
      meth get(I $)
         if I >= 0 andthen I =< {Array.high @store} then
            {Array.get @store I}
         else
            raise "Invalid index: "#I end
         end
      end
      meth put(I Obj)
         if I >= 0 andthen I =< {Array.high @store} then
            {Array.put @store I Obj}
         else
            raise "Invalid index: "#I end
         end
      end
      meth size($)
         @fillPointer
      end
      meth position(Obj $)
         fun {Search I}
            if I >= {self size($)} then nil
            elseif Obj == {self get(I $)} then I
            else {Search I+1}
            end
         end
      in
         {Search 0}
      end
      meth find(Obj $)
         fun {Search I}
            if I >= {self size($)} then nil
            elseif Obj == {self get(I $)} then {self get(I $)}
            else {Search I+1}
            end
         end
      in
         {Search 0}
      end
      meth findIf(P $)
         fun {Search I}
            if I >= {self size($)} then nil
            elseif {P {self get(I $)}} then {self get(I $)}
            else {Search I+1}
            end
         end
      in
         {Search 0}
      end
      meth insert(I Obj)
         proc {Extend}
            High = {Array.high @store}
         in
            if @fillPointer > High then
               A = {NewArray 0 2 * (High + 1) nil}
            in
               for J in 0..High do A.J := (@store).J end
               store := A
            end
            fillPointer := @fillPointer + 1
         end
         proc {ShiftUp}
            for J in (@fillPointer-1)..(I+1);~1 do (@store).J := (@store).(J-1) end
         end
      in
         if I >= 0 andthen I =< {self size($)} then
            {Extend}
            {ShiftUp}
            {self put(I Obj)}
         else
            raise "Invalid index: "#I end
         end
      end
      meth delete(I $)
         proc {ShiftDown}
            for J in (I+1)..(@fillPointer-1) do (@store).(J-1) := (@store).J end
         end
         Doomed = {self get(I $)}
      in
         if I >= 0 andthen I < {self size($)} then
            {ShiftDown}
            fillPointer := @fillPointer - 1
            Doomed
         else
            raise "Invalid index: "#I end
         end
      end
      meth elt(I $)
         {self get(I $)}
      end
      meth add(Obj)
         {self insert({self size($)} Obj)}
      end
      meth binarySearch(Target Test $)
         fun {Search A Low High}
            if High < Low then
               ~(Low + 1)
            else
               Mid = (Low + High) div 2
               Current = {Array.get A Mid}
            in
               if {Test Current Target} then {Search A Mid+1 High}
               elseif {Test Target Current} then {Search A Low Mid-1}
               else Mid
               end
            end
         end
      in
         {Search @store 0 @fillPointer-1}
      end
      meth shuffle
         store := {Core.shuffle @store}
      end
   end

   fun {MakeVector N}
      {New Vector init(size: N)}
   end
end