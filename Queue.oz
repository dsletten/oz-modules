%%%
%%%   Name:               Queue.oz
%%%
%%%   Started:            Sat Apr 19 22:52:57 2025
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
   MakePersistentQueue

define
   class Queue from Container.dispenser
      meth init
         skip
      end
      meth isEmpty($)
         {self size($)} == 0
      end
      meth enqueue
         skip
      end
      meth dequeue($)
         if {self isEmpty($)} then
            raise "Empty queue" end
         else
            {self dequeueQueue($)}
         end
      end
      meth front($)
         if {self isEmpty($)} then
            raise "Empty queue" end
         else
            {self frontQueue($)}
         end
      end
   end
   class PersistentQueue from Queue
      attr front rear count
      meth init(front:Front<=nil rear:Rear<=nil count:Count<=0)
         front := Front
         rear := Rear
         count := Count
      end
      meth size($)
         @count
      end
      meth clear($)
         {New PersistentQueue init}
      end
      meth enqueue(O $)
         if {self isEmpty($)} then
            {New PersistentQueue init(front:[O] rear:nil count:1)}
         else
            {New PersistentQueue init(front:@front rear:O|@rear count:@count + 1)}
         end
      end
      meth dequeueQueue($)
         if @front.2 == nil then
            {New PersistentQueue init(front:{Reverse @rear} rear:nil count:@count - 1)}
         else
            {New PersistentQueue init(front:@front.2 rear:@rear count:@count - 1)}
         end
      end
      meth frontQueue($)
         @front.1
      end
      meth elements($)
         fun {ToList Queue Result}
              if {Queue isEmpty($)} then
                 Result
              else
                 {ToList {Queue dequeue($)} {Append Result [{Queue front($)}]}}
              end
         end
      in
         {ToList self nil}
      end
   end

   fun {MakePersistentQueue}
      {New PersistentQueue init}
   end
end
   