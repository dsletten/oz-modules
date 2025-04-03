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
export
   readNumberP:ReadNumberP
   readNumber:ReadNumber
   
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
end
   