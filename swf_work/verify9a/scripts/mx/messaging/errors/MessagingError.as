package mx.messaging.errors
{
   public class MessagingError extends Error
   {
      
      public function MessagingError(param1:String)
      {
         // method body index: 1643 method index: 2005
         super(param1);
      }
      
      public function toString() : String
      {
         // method body index: 1644 method index: 2006
         var _loc1_:String = "[MessagingError";
         if(message != null)
         {
            _loc1_ += " message=\'" + message + "\']";
         }
         else
         {
            _loc1_ += "]";
         }
         return _loc1_;
      }
   }
}

