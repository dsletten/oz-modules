%%%
%%%   Name:               TestVector.oz
%%%
%%%   Started:            Sat Mar 29 03:53:13 2025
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
   Vector

define
   V = {Vector.makeVector 4}

   {V add("pung")}
   {V add("foo")}
   {System.showInfo {V size($)}}
   {System.showInfo {V elt(0 $)}}
   {System.showInfo {V elt(1 $)}}

   {V add("bar")}
   {V add("baz")}
   {V add("sneep")}

   {System.showInfo {V elt(3 $)}}
   {System.showInfo {V elt(4 $)}}

   {System.showInfo {V position("pung" $)}}
   {System.showInfo {V position("punk" $)}}
   {System.showInfo {V position("sneep" $)}}

   {System.showInfo {V find("pung" $)}}
   {System.showInfo {V find("punk" $)}}

   {System.showInfo {V findIf(fun {$ S} {Length S} == 5 end $)}}
end
