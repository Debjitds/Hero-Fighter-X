package mx.messaging.messages
{
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class AsyncMessageExt extends AsyncMessage implements IExternalizable
   {
      
      private var _message:AsyncMessage;
      
      public function AsyncMessageExt(param1:AsyncMessage = null)
      {
         // method body index: 3063 method index: 3534
         super();
         this._message = param1;
      }
      
      override public function writeExternal(param1:IDataOutput) : void
      {
         // method body index: 3064 method index: 3535
         if(this._message != null)
         {
            this._message.writeExternal(param1);
         }
         else
         {
            super.writeExternal(param1);
         }
      }
      
      override public function get messageId() : String
      {
         // method body index: 3065 method index: 3536
         if(this._message != null)
         {
            return this._message.messageId;
         }
         return super.messageId;
      }
   }
}

