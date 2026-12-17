%%%
%%%   Name:               Lisp.oz
%%%
%%%   Started:            Tue Mar 11 19:06:11 2025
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
%%%   Notes: Originally ~/oz/books/Slade/Lisp.oz
%%%
%%%   declare
%%%   [Lisp] = {Module.link ['/home/slytobias/oz/modules/Lisp.ozf']}
%%%
%%%

functor
export
   Car
   Cdr
   Cons
   Consp
   Atom
   Null
   Eq
   First
   Second
   Third
   Fourth
   Fifth
   Sixth
   Seventh
   Eighth
   Ninth
   Tenth
   Rest
   Assoc
   Every
   Some
   NotAny
   NotEvery
   Rem
   Mod
   Gcd
   Lcm
   Zerop
   Plusp
   Minusp
   Signum
   Log2
   Pi
   DegToRad
   Apply
   Find
   Position
   RemoveDuplicates
   IsSubset
   Identity
   Complement
   Constantly
   
define
   % fun {Car H|_}
   %    H
   % end
   % fun {Cdr _|T}
   %    T
   % end
   fun {Car L} % Lisp semantics
      case L
      of nil then nil
      [] H|_ then H
      end
   end
   fun {Cdr L}
      case L
      of nil then nil
      [] _|T then T
      end
   end
   fun {Cons Car Cdr}
      Car|Cdr
   end
   fun {Consp Obj}
      case Obj
      of _|_ then true
      else false
      end
   end
   fun {Atom Obj}
      {Not {Consp Obj}}
   end
   fun {Null Obj}
      case Obj
      of nil then true
      else false
      end
   end
   fun {Eq O1 O2}
      O1 == O2
   end
   % fun {First L}
   %    {Car L}
   % end
   First = Car
   fun {Second L}
      {Nth L 2}
   end
   fun {Third L}
      {Nth L 3}
   end
   fun {Fourth L}
      {Nth L 4}
   end
   fun {Fifth L}
      {Nth L 5}
   end
   fun {Sixth L}
      {Nth L 6}
   end
   fun {Seventh L}
      {Nth L 7}
   end
   fun {Eighth L}
      {Nth L 8}
   end
   fun {Ninth L}
      {Nth L 9}
   end
   fun {Tenth L}
      {Nth L 10}
   end
   % fun {Rest L}
   %    {Cdr L}
   % end
   Rest = Cdr

   fun {Assoc K A}
      case A
      of (!K|_)|_ then {First A}
      [] _|T then {Assoc K T}
      else nil
      end
   end

   fun {Rem M N}
      M mod N
   end
   
   fun {Mod M N}
      Remainder = {Rem M N}
   in
      if Remainder \= 0 andthen if M < 0 then N > 0 else N < 0 end then
         N + Remainder
      else Remainder
      end
   end
   fun {Gcd M N}
      if N == 0 then {Abs M}
      else {Gcd N {Mod M N}}
      end
   end
   fun {Lcm M N}
      {Abs M * N} div {Gcd M N}
   end
   fun {Zerop X}
      if {IsInt X} then X == 0
      elseif {IsFloat X} then X == 0.0
      end
   end
   fun {Plusp X}
      if {IsInt X} then X > 0
      elseif {IsFloat X} then X > 0.0
      end
   end
   fun {Minusp X}
      if {IsInt X} then X < 0
      elseif {IsFloat X} then X < 0.0
      end
   end
   fun {Signum X}
      if {IsInt X} then
         if X == 0 then X
         else X div {Abs X}
         end
      else
         if X == 0.0 then X
         else X / {Abs X}
         end
      end
   end

   fun {Log2 X B}
      {Log X}/{Log B}
   end
   Pi = 4.0 * {Atan 1.0}
   fun {DegToRad D}
      D * Pi / 180.0
   end

   Every = All
   Some = List.some

   fun {NotAny L F}
      {Not {Some L F}}
   end
   fun {NotEvery L F}
      {Not {All L F}}
   end

   fun {Apply F Args}
      R
   in
      {Procedure.apply F {Append Args [R]}}
      R
   end

%   fun {Find X Ys Key Test}
%    fun {Find X Ys}
%       case Ys
%       of nil then false
%       [] Y|Yr then
% %         if X == Y then Y
%          if X == Y then true
%          else {Find X Yr}
%          end
%       end
%    end

   fun {Find X Ys}
      case Ys
      of nil then false
      [] !X|_ then true
      [] _|Yr then {Find X Yr}
      end
   end
   
   fun {Position O L}
      fun {Locate I L}
         case L
         of nil then nil
         [] !O|_ then I
         [] _|T then {Locate I+1 T}
         end
      end
   in
      {Locate 0 L}
   end

   fun {RemoveDuplicates L}
      case L
      of nil then nil
      [] H|T andthen {Member H T} then {RemoveDuplicates T}
      [] H|T then H|{RemoveDuplicates T}
      end
   end

   fun {IsSubset As Bs}
      case As
      of nil then true
      [] A|Ar then {Member A Bs} andthen {IsSubset Ar Bs}
      end
   end

   fun {Identity X}
      X
   end
   %%%
   %%%    Limited to specific cases
   %%%    
   % fun {Complement F}
   %    fun {$ X} {Not {F X}} end
   % end
   fun {Complement F}
      case {Procedure.arity F}
      of 1 then fun {$} {Not {F}} end
      [] 2 then fun {$ X} {Not {F X}} end
      [] 3 then fun {$ X Y} {Not {F X Y}} end
      [] 4 then fun {$ X Y Z} {Not {F X Y Z}} end
      else raise sorry("Can't deal") end
      end
   end

   fun {Constantly X}
      fun {$ _} X end
   end
end
