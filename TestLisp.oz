%%%
%%%   Name:               TestLisp.oz
%%%
%%%   Started:            Tue Mar 11 19:07:51 2025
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
   Lisp

define
   proc {TestCar}
      try
         {Lisp.assertEqual 1 {Lisp.car [1 2 3]} ""}
         {Lisp.assertEqual 1 {Lisp.car {Lisp.car [[1 2] 3]}} ""}
         {Lisp.assertEqual nil {Lisp.car nil} ""}
      catch _ then
         {System.showInfo "Something went wrong!"}
      end
   end

   proc {TestCdr}
      try
         {Lisp.assertEqual [2 3] {Lisp.cdr [1 2 3]} ""}
         {Lisp.assertEqual nil {Lisp.cdr {Lisp.cdr [1 2]}} ""}
         {Lisp.assertEqual [2] {Lisp.cdr {Lisp.car [[1 2] 3]}} ""}
         {Lisp.assertEqual nil {Lisp.cdr nil} ""}
      catch _ then
         {System.showInfo "Something went wrong!"}
      end
   end

   proc {TestPlusp}
      try
         {Lisp.assert {Lisp.plusp 1} ""}
         {Lisp.assert {Lisp.plusp 1.3} ""}
         {Lisp.assert {Not {Lisp.plusp 0}} ""}
         {Lisp.assert {Not {Lisp.plusp 0.0}} ""}
         {Lisp.assert {Not {Lisp.plusp ~9}} ""}
         {Lisp.assert {Not {Lisp.plusp ~9.0}} ""}
      catch _ then
         {System.showInfo "Something went wrong!"}
      end
   end

   {TestCar}
   {TestCdr}
   {TestPlusp}
end
