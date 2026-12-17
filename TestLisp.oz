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

   proc {TestTotally}
      try
         {Lisp.assert {Lisp.totally nil} ""}
         {Lisp.assert {Lisp.totally [true]} ""}
         {Lisp.assert {Lisp.totally [true true true true true]} ""}
         {Lisp.assert {Not {Lisp.totally [true false true]}} ""}
      catch _ then
         {System.showInfo "Something went wrong!"}
      end
   end
   
   proc {TestAsIf}
      try
         {Lisp.assert {Lisp.asIf nil} ""}
         {Lisp.assert {Lisp.asIf [false]} ""}
         {Lisp.assert {Lisp.asIf [false false false false false]} ""}
         {Lisp.assert {Not {Lisp.asIf [false true false]}} ""}
      catch _ then
         {System.showInfo "Something went wrong!"}
      end
   end

   proc {TestPosition}
      try
         {Lisp.assertEqual nil {Lisp.position 8 nil}}
         {Lisp.assertEqual nil {Lisp.position 8 [1 2]}}
         {Lisp.assertEqual 0 {Lisp.position 8 [8 1 2]}}
         {Lisp.assertEqual 1 {Lisp.position 8 [0 8 1 2]}}
         {Lisp.assertEqual 2 {Lisp.position 8 [0 4 8 1 2]}}
      catch _ then
         {System.showInfo "Position failed!"}
      end
   end
   
   
   {TestCar}
   {TestCdr}
   {TestPlusp}
   {TestTotally}
   {TestAsIf}
   {TestPosition}
end
