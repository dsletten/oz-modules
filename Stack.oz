%%%
%%%   Name:               Stack.oz
%%%
%%%   Started:            Sat Apr 19 22:46:03 2025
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
   Container at 'file:///home/slytobias/oz/modules/Container.ozf'
export
   MakePersistentStack
   
define
   class Stack from Container.dispenser
      meth init
         skip
      end
      meth pop($)
         if {self isEmpty($)} then
            raise 'Empty stack' end
         else
            {self popStack($)}
         end
      end
      meth peek($)
         if {self isEmpty($)} then
            raise 'Empty stack' end
         else
            {self peekStack($)}
         end
      end
      meth fill(count:C<=1000 $)
         for I in 1; I =< C; I+1 do
            {self push(I)}
         end

         self
      end
   end
   class PersistentStack from Stack
      attr top count
      meth init(top:Top<=nil count:Count<=0)
         top := Top
         count := Count
      end
      meth size($)
         @count
      end
      meth isEmpty($)
         @top == nil
      end
      meth clear($)
         {New PersistentStack init}
      end
      meth push(O $)
         {New PersistentStack init(top:O|@top count:@count + 1)}
      end
      meth popStack($)
         {New PersistentStack init(top:@top.2 count:@count - 1)}
      end
      meth peekStack($)
         @top.1
      end
      meth fill(count:C<=1000 $)
         local
            fun {FillStack S I}
               if I == 0 then
                  S
               else
                  {FillStack {S push(I)} I-1}
               end
            end
         in
            {FillStack {New PersistentStack init} C}
         end
      end
      meth elements($)
         fun {ToList Stack}
              if {Stack isEmpty($)} then
                 nil
              else
                 {Stack peek($)}|{ToList {Stack pop($)}}
              end
         end
      in
         {ToList self}
      end
   end

   fun {MakePersistentStack}
      {New PersistentStack init}
   end
end
