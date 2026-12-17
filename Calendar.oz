%%%
%%%   Name:               Calendar.oz
%%%
%%%   Started:            Sat Feb 21 23:31:32 2026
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
   DayNames
   MonthNames
   MonthLength
   IsLeapYear

define
   DayNames = ["Monday" "Tuesday" "Wednesday" "Thursday" "Friday" "Saturday" "Sunday"]
   MonthNames = ["January" "February" "March" "April" "May" "June" "July" "August" "September" "October" "November" "December"]

   fun {MonthLength Month Year}
      if Month < 1 orelse Month > 12 then
         raise "Invalid month" end
      else
         if Month == 4 orelse Month == 6 orelse Month == 9 orelse Month == 11 then 30
         elseif Month == 2 then
            if {IsLeapYear Year} then 29 else 28 end
         else 31
         end
      end
   end

   fun {IsLeapYear Year}
      if Year mod 400 == 0 then true
      elseif Year mod 100 == 0 then false
      else Year mod 4 == 0
      end
   end
end
