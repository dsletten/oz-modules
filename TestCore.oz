%%%
%%%   Name:               TestCore.oz
%%%
%%%   Started:            Wed Oct  7 19:20:35 2026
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
   Core
   Vector

define
   proc {TestMostLeastN}
      try
         {Core.assertEqual [nil nil nil nil] {Core.mostLeastN nil Length} "Failed Length with empty list."}
         {Core.assertEqual [[[a b] [a c] [b a] [e g]] 2 [[a b] [a c] [b a] [e g]] 2] {Core.mostLeastN [[a b] [a c] [b a] [e g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[[a b] [a c] [e g]] 2 [[a]] 1] {Core.mostLeastN [[a b] [a c] [a] [e g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[[x x x]] 3 [[a]] 1] {Core.mostLeastN [[a b] [a c] [a] [e g] [x x x]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[~28] 28 [0] 0] {Core.mostLeastN [~9 8 ~7 3 25 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [[28 ~28] 28 [0] 0] {Core.mostLeastN [~9 8 ~7 3 25 28 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [[&u] 117 [&  &  & ] 32] {Core.mostLeastN "Is this not pung?" Core.identity} "Failed lexicographic order."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestMostLeast}
      try
         {Core.assertEqual [nil nil nil nil] {Core.mostLeast nil Length} "Failed Length with empty list."}
         {Core.assertEqual [nil 0 nil 0] {Core.mostLeast [nil] Length} "Failed Length with empty singleton list."}
         {Core.assertEqual [[a b] 2 [a b] 2] {Core.mostLeast [[a b]] Length} "Failed Length with non-empty singleton list."}
         {Core.assertEqual [[a b] 2 [a b] 2] {Core.mostLeast [[a b] [b c] [b a] [e f]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[a b c] 3 [a] 1] {Core.mostLeast [[a b] [a b c] [a] [z] [e f g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[e f g h i j] 6 [a] 1] {Core.mostLeast [[a b] [a b c] [a] [e f g h i j]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [nil nil nil nil] {Core.mostLeast "" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&a 97 &a 97] {Core.mostLeast "a" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&a 97 &a 97] {Core.mostLeast "aaaaaaaa" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&u 117 &  32] {Core.mostLeast "Is this not pung?" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual ["abc" 3 "a" 1] {Core.mostLeast ["ab" "abc" "a" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual ["abcdefg" 7 "ab" 2] {Core.mostLeast ["ab" "abc" "abcdefg" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual [nil nil nil nil] {Core.mostLeast nil Abs} "Failed Abs with empty list."}
         {Core.assertEqual [8 8 8 8] {Core.mostLeast [8] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [8 8 8 8] {Core.mostLeast [8 ~8 8 ~8] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [~28 28 0 0] {Core.mostLeast [~9 8 ~7 3 25 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [28 28 0 0] {Core.mostLeast [~9 8 ~7 3 25 28 0 ~28] Abs} "Failed Abs with non-empty list."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestMostN}
      try
         {Core.assertEqual [nil nil] {Core.mostN nil Length} "Failed Length with empty list."}
         {Core.assertEqual [[[a b] [a c] [b a] [e g]] 2] {Core.mostN [[a b] [a c] [b a] [e g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[[a b] [a c] [e g]] 2] {Core.mostN [[a b] [a c] [a] [e g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[[a b c] [e f g]] 3] {Core.mostN [[a b] [a b c] [a] [e f g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [["abc" "efg"] 3] {Core.mostN ["ab" "abc" "a" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual [[&u] 117] {Core.mostN "Is this not pung?" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [[~28] 28] {Core.mostN [~9 8 ~7 3 25 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [[28 ~28] 28] {Core.mostN [~9 8 ~7 3 25 28 0 ~28] Abs} "Failed Abs with non-empty list."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestMost}
      try
         {Core.assertEqual [nil nil] {Core.most nil Length} "Failed Length with empty list."}
         {Core.assertEqual [nil 0] {Core.most [nil] Length} "Failed Length with empty singleton list."}
         {Core.assertEqual [[a b] 2] {Core.most [[a b]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[a] 1] {Core.most [[a] [b] [c] [d]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[a b c] 3] {Core.most [[a b] [a b c] [a] [e f g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[e f g h i j] 6] {Core.most [[a b] [a b c] [a] [e f g h i j]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [nil nil] {Core.most "" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&a 97] {Core.most "a" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&a 97] {Core.most "aaaaaaaaaa" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&u 117] {Core.most "Is this not pung?" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual ["abc" 3] {Core.most ["ab" "abc" "a" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual ["abcdefg" 7] {Core.most ["ab" "abc" "a" "abcdefg" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual [nil nil] {Core.most nil Abs} "Failed Abs with empty list."}
         {Core.assertEqual [8 8] {Core.most [8] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [8 8] {Core.most [8 ~8 8 ~8] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [~28 28] {Core.most [~9 8 ~7 3 25 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [28 28] {Core.most [~9 8 ~7 3 25 28 0 ~28] Abs} "Failed Abs with non-empty list."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestLeastN}
      try
         {Core.assertEqual [nil nil] {Core.leastN nil Length} "Failed Length with empty list."}
         {Core.assertEqual [[[a b] [a c] [b a] [e g]] 2] {Core.leastN [[a b] [a c] [b a] [e g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[[a]] 1] {Core.leastN [[a b] [a c] [a] [e g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[[a] [b]] 1] {Core.leastN [[a b] [a b c] [a] [e f g] [b]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [["a"] 1] {Core.leastN ["ab" "abc" "a" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual [["x" "a"] 1] {Core.leastN ["ab" "x" "abc" "a" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual [[&  &  & ] 32] {Core.leastN "Is this not pung?" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [[0] 0] {Core.leastN [~9 8 ~7 3 25 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [[0 0] 0] {Core.leastN [~9 8 0 ~7 3 25 28 0 ~28] Abs} "Failed Abs with non-empty list."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestLeast}
      try
         {Core.assertEqual [nil nil] {Core.least nil Length} "Failed Length with empty list."}
         {Core.assertEqual [nil 0] {Core.least [nil] Length} "Failed Length with empty singleton list."}
         {Core.assertEqual [[a b] 2] {Core.least [[a b]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[a] 1] {Core.least [[a] [b] [c] [d]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [[a] 1] {Core.least [[a b] [a b c] [a] [e f g]] Length} "Failed Length with non-empty list."}
         {Core.assertEqual [nil nil] {Core.least "" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&a 97] {Core.least "a" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&a 97] {Core.least "aaaaaaaaaa" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual [&  32] {Core.least "Is this not pung?" Core.identity} "Failed lexicographic order."}
         {Core.assertEqual ["a" 1] {Core.least ["ab" "abc" "a" "efg"] Length} "Failed Length with non-empty list of strings."}
         {Core.assertEqual [nil nil] {Core.least nil Abs} "Failed Abs with empty list."}
         {Core.assertEqual [8 8] {Core.least [8] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [8 8] {Core.least [8 ~8 8 ~8] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [0 0] {Core.least [~9 8 ~7 3 25 0 ~28] Abs} "Failed Abs with non-empty list."}
         {Core.assertEqual [~1 1] {Core.least [~9 8 ~7 3 ~1 25 28 1 ~28] Abs} "Failed Abs with non-empty list."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestBestWorst}
      try
         {Core.assertEqual [nil nil] {Core.bestWorst nil Value.'>'} "Failed with empty list."}
         {Core.assertEqual [1 1] {Core.bestWorst [1 1 1] Value.'>'} "Failed list of identical values."} 
         {Core.assertEqual [1 1] {Core.bestWorst [1 1 1] Value.'<'} "Failed list of identical values."} 
         {Core.assertEqual [5 1] {Core.bestWorst [1 2 3 4 5] Value.'>'} "Failed > list of values."}
         {Core.assertEqual [1 5] {Core.bestWorst [1 2 3 4 5] Value.'<'} "Failed < list of values."}

         local
            V = {Vector.makeVector 5}
         in
            for Elt in [1 2 3 4 5] do
               {V add(Elt)}
            end
            {V shuffle}
            {Core.assertEqual [5 1] {Core.bestWorst for I in [0 1 2 3 4] collect:C do {C {V get(I $)}} end Value.'>'} "Failed > random list of values."}
            {Core.assertEqual [1 5] {Core.bestWorst for I in [0 1 2 3 4] collect:C do {C {V get(I $)}} end Value.'<'} "Failed < random list of values."}
         end

         {Core.assertEqual [&u & ] {Core.bestWorst "Is this not pung?" Value.'>'} "Failed ascending lexicographic order."}
         {Core.assertEqual [&  &u] {Core.bestWorst "Is this not pung?" Value.'<'} "Failed descending lexicographic order."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestComplement}
      try
         {Core.assertEqual false {{Core.complement fun {$} true end}} "Constant false"}
         {Core.assertEqual true {{Core.complement fun {$} false end}} "Constant true"}
         {Core.assertEqual true {{Core.complement IsOdd} 2} "Is not odd."}
         {Core.assertEqual false {{Core.complement IsOdd} 3} "Is not odd."}
         {Core.assertEqual false {{Core.complement Value.'<'} 2 3} "Greater than or equal to."}
         {Core.assertEqual true {{Core.complement Value.'<'} 3 2} "Greater than or equal to."}
         {Core.assertEqual true {{Core.complement Value.'<'} 3 3} "Greater than or equal to."}
         try
            Comp = {Core.complement fun {$ A B C D E} (A + B) == (C * D - E) end}
         in
            raise expectedFailure(Comp) end
         catch sorry(E) then
            {Core.assertEqual "Can't deal" E "Can't handle 5 args."}
         end
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end

   proc {TestMappend}
      fun {NumberAndNegation X}
         if {IsNumber X} then [X ~X]
         else nil
         end
      end
   in
      try
         {Core.assertEqual [1 ~1 2 ~2 3 ~3] {Core.mappend [testing 1 2 3 test] NumberAndNegation} "Negated lists of numbers."}
      catch E then
         {System.showInfo "Something went wrong!"#E}
      end
   end
      
   {TestMostLeastN}
   {TestMostLeast}
   {TestMostN}
   {TestMost}
   {TestLeastN}
   {TestLeast}

   {TestBestWorst}

   {TestComplement}
   {TestMappend}
end






% (deftest test-best ()
%   (check
%    {Core.assertEqual '() (best #'> '()))
%    {Core.assertEqual '() (best #'> #()))
%    (= 1 (best #'> '(1 1 1)))
%    (= 1 (best #'< '(1 1 1)))
%    (= 5 (best #'> '(1 2 3 4 5)))
%    (= 1 (best #'< '(1 2 3 4 5)))
%    (= 5 (best #'> (shuffle (vector 1 2 3 4 5))))
%    (= 1 (best #'< (shuffle (vector 1 2 3 4 5))))
%    (char= #\u (best #'char> "Is this not pung?"))
%    (char= #\Space (best #'char< "Is this not pung?"))
%    (let ((dudes (list (make-instance 'dude :name "Bob" :height 64)
%                       (make-instance 'dude :name "Tom" :height 73)
%                       (make-instance 'dude :name "Larry" :height 70))))
%      (string= "Tom" (name (best #'tallerp dudes))))
%    (let ((dudes (list (make-instance 'dude :name "Bob" :height 64)
%                       (make-instance 'dude :name "Tom" :height 73)
%                       (make-instance 'dude :name "Larry" :height 70))))
%      (string= "Bob" (name (best #'shorterp dudes)))) ))

% (deftest test-worst ()
%   (check
%    {Core.assertEqual '() (worst #'> '()))
%    {Core.assertEqual '() (worst #'> #()))
%    (= 1 (worst #'> '(1 1 1)))
%    (= 1 (worst #'< '(1 1 1)))
%    (= 1 (worst #'> '(1 2 3 4 5)))
%    (= 5 (worst #'< '(1 2 3 4 5)))
%    (= 1 (worst #'> (shuffle (vector 1 2 3 4 5))))
%    (= 5 (worst #'< (shuffle (vector 1 2 3 4 5))))
%    (char= #\Space (worst #'char> "Is this not pung?"))
%    (char= #\u (worst #'char< "Is this not pung?"))
%    (let ((dudes (list (make-instance 'dude :name "Bob" :height 64)
%                       (make-instance 'dude :name "Tom" :height 73)
%                       (make-instance 'dude :name "Larry" :height 70))))
%      (string= "Bob" (name (worst #'tallerp dudes))))
%    (let ((dudes (list (make-instance 'dude :name "Bob" :height 64)
%                       (make-instance 'dude :name "Tom" :height 73)
%                       (make-instance 'dude :name "Larry" :height 70))))
%      (string= "Tom" (name (worst #'shorterp dudes)))) ))


% (deftest test-bestn ()
%   (check
%    {Core.assertEqual (bestn #'> '()) '())
%    {Core.assertEqual (bestn #'> '(1 1 1)) '(1 1 1))
%    {Core.assertEqual (bestn #'< '(1 1 1)) '(1 1 1))
%    {Core.assertEqual (bestn #'> '(1 2 3 4 5)) '(5))
%    {Core.assertEqual (bestn #'> '(1 2 5 3 4 5)) '(5 5))
%    {Core.assertEqual (bestn #'> '(4 1 2 3 4 5)) '(5))
%    {Core.assertEqual (bestn #'< '(1 2 3 4 5)) '(1))
%    {Core.assertEqual (bestn #'> #()) '())
%    {Core.assertEqual (bestn #'> (shuffle (vector 1 2 3 4 5 5 5))) '(5 5 5))
%    {Core.assertEqual (bestn #'< (shuffle (vector 1 1 1 2 3 4 5))) '(1 1 1))
%    {Core.assertEqual (bestn #'char> "Is this not png?") '(#\t #\t))
%    {Core.assertEqual (bestn #'char-greaterp "Is this NOT png?") '(#\t #\T))
%    {Core.assertEqual (bestn #'char< "Is this not pung?") '(#\Space #\Space #\Space))
%    (let ((dudes (list (make-instance 'dude :name "Bob" :height 64)
%                       (make-instance 'dude :name "Tom" :height 73)
%                       (make-instance 'dude :name "Larry" :height 70)
%                       (make-instance 'dude :name "Jim" :height 73))))
%      {Core.assertEqual (mapcar #'name (bestn #'tallerp dudes)) '("Tom" "Jim")))) )





