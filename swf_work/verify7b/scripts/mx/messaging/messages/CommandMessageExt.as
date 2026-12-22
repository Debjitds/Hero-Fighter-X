package mx.messaging.messages
{
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class CommandMessageExt extends CommandMessage implements IExternalizable
   {
      
      private var _message:CommandMessage;
      
      public function CommandMessageExt(param1:CommandMessage = null)
      {
         // method body index: 3548 method index: 4019
         super();
         this._message = param1;
      }
      
      override public function writeExternal(param1:IDataOutput) : void
      {
         // method body index: 3549 method index: 4020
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
         // method body index: 3550 method index: 4021
         if(this._message != null)
         {
            return this._message.messageId;
         }
         return super.messageId;
      }
   }
}

