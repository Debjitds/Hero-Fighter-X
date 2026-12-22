package mx.messaging.messages
{
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class AcknowledgeMessageExt extends AcknowledgeMessage implements IExternalizable
   {
      
      private var _message:AcknowledgeMessage;
      
      public function AcknowledgeMessageExt(param1:AcknowledgeMessage = null)
      {
         // method body index: 3543 method index: 4014
         super();
         this._message = param1;
      }
      
      override public function writeExternal(param1:IDataOutput) : void
      {
         // method body index: 3544 method index: 4015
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
         // method body index: 3545 method index: 4016
         if(this._message != null)
         {
            return this._message.messageId;
         }
         return super.messageId;
      }
   }
}

