package mx.messaging.messages
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   
   public class CommandMessage extends AsyncMessage
   {
      
      // method body index: 3053 method index: 3524
      public static const SUBSCRIBE_OPERATION:uint = // method body index: 3053 method index: 3524
      0;
      
      public static const UNSUBSCRIBE_OPERATION:uint = // method body index: 3053 method index: 3524
      1;
      
      public static const POLL_OPERATION:uint = // method body index: 3053 method index: 3524
      2;
      
      public static const CLIENT_SYNC_OPERATION:uint = // method body index: 3053 method index: 3524
      4;
      
      public static const CLIENT_PING_OPERATION:uint = // method body index: 3053 method index: 3524
      5;
      
      public static const CLUSTER_REQUEST_OPERATION:uint = // method body index: 3053 method index: 3524
      7;
      
      public static const LOGIN_OPERATION:uint = // method body index: 3053 method index: 3524
      8;
      
      public static const LOGOUT_OPERATION:uint = // method body index: 3053 method index: 3524
      9;
      
      public static const MESSAGING_VERSION:String = // method body index: 3053 method index: 3524
      "DSMessagingVersion";
      
      public static const SUBSCRIPTION_INVALIDATE_OPERATION:uint = // method body index: 3053 method index: 3524
      10;
      
      public static const MULTI_SUBSCRIBE_OPERATION:uint = // method body index: 3053 method index: 3524
      11;
      
      public static const DISCONNECT_OPERATION:uint = // method body index: 3053 method index: 3524
      12;
      
      public static const TRIGGER_CONNECT_OPERATION:uint = // method body index: 3053 method index: 3524
      13;
      
      public static const UNKNOWN_OPERATION:uint = // method body index: 3053 method index: 3524
      10000;
      
      public static const AUTHENTICATION_MESSAGE_REF_TYPE:String = // method body index: 3053 method index: 3524
      "flex.messaging.messages.AuthenticationMessage";
      
      public static const SELECTOR_HEADER:String = // method body index: 3053 method index: 3524
      "DSSelector";
      
      public static const PRESERVE_DURABLE_HEADER:String = // method body index: 3053 method index: 3524
      "DSPreserveDurable";
      
      public static const NEEDS_CONFIG_HEADER:String = // method body index: 3053 method index: 3524
      "DSNeedsConfig";
      
      public static const ADD_SUBSCRIPTIONS:String = // method body index: 3053 method index: 3524
      "DSAddSub";
      
      public static const REMOVE_SUBSCRIPTIONS:String = // method body index: 3053 method index: 3524
      "DSRemSub";
      
      public static const SUBTOPIC_SEPARATOR:String = // method body index: 3053 method index: 3524
      "_;_";
      
      public static const POLL_WAIT_HEADER:String = // method body index: 3053 method index: 3524
      "DSPollWait";
      
      public static const NO_OP_POLL_HEADER:String = // method body index: 3053 method index: 3524
      "DSNoOpPoll";
      
      public static const CREDENTIALS_CHARSET_HEADER:String = // method body index: 3053 method index: 3524
      "DSCredentialsCharset";
      
      public static const MAX_FREQUENCY_HEADER:String = // method body index: 3053 method index: 3524
      "DSMaxFrequency";
      
      public static const HEARTBEAT_HEADER:String = // method body index: 3053 method index: 3524
      "DS<3";
      
      private static const OPERATION_FLAG:uint = // method body index: 3053 method index: 3524
      1;
      
      private static var operationTexts:Object = // method body index: 3053 method index: 3524
      null;
      
      public var operation:uint;
      
      public function CommandMessage()
      {
         // method body index: 3055 method index: 3526
         super();
         this.operation = UNKNOWN_OPERATION;
      }
      
      public static function getOperationAsString(param1:uint) : String
      {
         // method body index: 3054 method index: 3525
         if(operationTexts == null)
         {
            operationTexts = {};
            operationTexts[SUBSCRIBE_OPERATION] = "subscribe";
            operationTexts[UNSUBSCRIBE_OPERATION] = "unsubscribe";
            operationTexts[POLL_OPERATION] = "poll";
            operationTexts[CLIENT_SYNC_OPERATION] = "client sync";
            operationTexts[CLIENT_PING_OPERATION] = "client ping";
            operationTexts[CLUSTER_REQUEST_OPERATION] = "cluster request";
            operationTexts[LOGIN_OPERATION] = "login";
            operationTexts[LOGOUT_OPERATION] = "logout";
            operationTexts[SUBSCRIPTION_INVALIDATE_OPERATION] = "subscription invalidate";
            operationTexts[MULTI_SUBSCRIBE_OPERATION] = "multi-subscribe";
            operationTexts[DISCONNECT_OPERATION] = "disconnect";
            operationTexts[TRIGGER_CONNECT_OPERATION] = "trigger connect";
            operationTexts[UNKNOWN_OPERATION] = "unknown";
         }
         var _loc2_:* = operationTexts[param1];
         return _loc2_ == undefined ? param1.toString() : String(_loc2_);
      }
      
      override public function getSmallMessage() : IMessage
      {
         // method body index: 3056 method index: 3527
         if(this.operation == POLL_OPERATION)
         {
            return new CommandMessageExt(this);
         }
         return null;
      }
      
      override protected function addDebugAttributes(param1:Object) : void
      {
         // method body index: 3057 method index: 3528
         super.addDebugAttributes(param1);
         param1["operation"] = getOperationAsString(this.operation);
      }
      
      override public function toString() : String
      {
         // method body index: 3058 method index: 3529
         return getDebugString();
      }
      
      override public function readExternal(param1:IDataInput) : void
      {
         // method body index: 3059 method index: 3530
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
            if(_loc3_ == 0)
            {
               if((_loc4_ & OPERATION_FLAG) != 0)
               {
                  this.operation = param1.readObject() as uint;
               }
               _loc5_ = 1;
            }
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
         // method body index: 3060 method index: 3531
         super.writeExternal(param1);
         var _loc2_:uint = 0;
         if(this.operation != 0)
         {
            _loc2_ |= OPERATION_FLAG;
         }
         param1.writeByte(_loc2_);
         if(this.operation != 0)
         {
            param1.writeObject(this.operation);
         }
      }
   }
}

