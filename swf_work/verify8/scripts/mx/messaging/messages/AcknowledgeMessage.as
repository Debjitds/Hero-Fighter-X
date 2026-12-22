package mx.messaging.messages
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   
   public class AcknowledgeMessage extends AsyncMessage implements ISmallMessage
   {
      
      // method body index: 3047 method index: 3518
      public static const ERROR_HINT_HEADER:String = // method body index: 3047 method index: 3518
      "DSErrorHint";
      
      public function AcknowledgeMessage()
      {
         // method body index: 3048 method index: 3519
         super();
      }
      
      override public function getSmallMessage() : IMessage
      {
         // method body index: 3049 method index: 3520
         var _loc1_:Object = this;
         if(_loc1_.constructor == AcknowledgeMessage)
         {
            return new AcknowledgeMessageExt(this);
         }
         return null;
      }
      
      override public function readExternal(param1:IDataInput) : void
      {
         // method body index: 3050 method index: 3521
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         super.readExternal(param1);
         var _loc2_:Array = readFlags(param1);
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as uint;
            _loc5_ = 0;
            if(_loc4_ >> _loc5_ != 0)
            {
               _loc6_ = _loc5_;
               while(_loc6_ < 6)
               {
                  if((_loc4_ >> _loc6_ & 1) != 0)
                  {
                     param1.readObject();
                  }
                  _loc6_++;
               }
            }
            _loc3_++;
         }
      }
      
      override public function writeExternal(param1:IDataOutput) : void
      {
         // method body index: 3051 method index: 3522
         super.writeExternal(param1);
         var _loc2_:uint = 0;
         param1.writeByte(_loc2_);
      }
   }
}

