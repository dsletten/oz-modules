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
   Head
   Tail
   Rem
   Mod
   Gcd
   Lcm
   Zerop
   Plusp
   Minusp
   Signum
   Constantly
   Apply
   Assert
   AssertEqual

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
   fun {First L}
      {Car L}
   end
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
   fun {Rest L}
      {Cdr L}
   end
   fun {Head L}
      {Car L}
   end
   fun {Tail L}
      {Cdr L}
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
   fun {Constantly X}
      fun {$} X end
   end
   fun {Apply F Args}
      R
   in
      {Procedure.apply F {Append Args [R]}}
      R
   end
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
end
