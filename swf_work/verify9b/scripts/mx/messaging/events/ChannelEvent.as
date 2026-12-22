package mx.messaging.events
{
   import flash.events.Event;
   import mx.messaging.Channel;
   
   public class ChannelEvent extends Event
   {
      
      // method body index: 1372 method index: 1734
      public static const CONNECT:String = // method body index: 1372 method index: 1734
      "channelConnect";
      
      public static const DISCONNECT:String = // method body index: 1372 method index: 1734
      "channelDisconnect";
      
      public var channel:Channel;
      
      public var connected:Boolean;
      
      public var reconnecting:Boolean;
      
      public var rejected:Boolean;
      
      public function ChannelEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Channel = null, param5:Boolean = false, param6:Boolean = false, param7:Boolean = false)
      {
         // method body index: 1374 method index: 1736
         super(param1,param2,param3);
         this.channel = param4;
         this.reconnecting = param5;
         this.rejected = param6;
         this.connected = param7;
      }
      
      public static function createEvent(param1:String, param2:Channel = null, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false) : ChannelEvent
      {
         // method body index: 1373 method index: 1735
         return new ChannelEvent(param1,false,false,param2,param3,param4,param5);
      }
      
      public function get channelId() : String
      {
         // method body index: 1375 method index: 1737
         if(this.channel != null)
         {
            return this.channel.id;
         }
         return null;
      }
      
      override public function clone() : Event
      {
         // method body index: 1376 method index: 1738
         return new ChannelEvent(type,bubbles,cancelable,this.channel,this.reconnecting,this.rejected,this.connected);
      }
      
      override public function toString() : String
      {
         // method body index: 1377 method index: 1739
         return formatToString("ChannelEvent","channelId","reconnecting","rejected","type","bubbles","cancelable","eventPhase");
      }
   }
}

