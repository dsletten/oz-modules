%%%
%%%   Name:               IO.oz
%%%
%%%   Started:            Tue Mar 11 20:37:23 2025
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
   Open
   System
export
   readNumberP:ReadNumberP
   readNumber:ReadNumber
   readNum:ReadNum
   
define
   fun {ReadNumberP S F P}
      try
         N = {F S}
      in
         if {P N} then
            N
         else
            nil
         end
      catch _ then
         nil
      end
   end

   fun {ReadNumber S F}
      {ReadNumberP S F fun {$ _} true end}
   end

   StdIn = {New class $ from Open.file Open.text end init(name:stdin)}

   fun {ReadNum Prompt}
%      {System.printInfo Prompt}
      {System.showInfo Prompt}
      try {StringToInt {StdIn getS($)}} % Only returns after EOF?!? (C-d)
      catch _ then 0
      end
   end
end
   