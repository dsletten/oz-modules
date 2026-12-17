%%%
%%%   Name:               Container.oz
%%%
%%%   Started:            Sat Apr 19 22:41:47 2025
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
   Container
   Dispenser

define
   class Container
      meth size($)
         raise 'Abstract method' end
      end
      meth isEmpty($)
         raise 'Abstract method' end
      end
   % meth clear
   %    raise 'Abstract method' end
   % end
   end
   class Dispenser from Container
   end
end