package mx.logging
{
   import flash.events.Event;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class LogEvent extends Event
   {
      
      // method body index: 1392 method index: 1754
      mx_internal static const VERSION:String = // method body index: 1392 method index: 1754
      "4.6.0.23201";
      
      public static const LOG:String = // method body index: 1392 method index: 1754
      "log";
      
      public var level:int;
      
      public var message:String;
      
      public function LogEvent(param1:String = "", param2:int = 0)
      {
         // method body index: 1394 method index: 1756
         super(LogEvent.LOG,false,false);
         this.message = param1;
         this.level = param2;
      }
      
      public static function getLevelString(param1:uint) : String
      {
         // method body index: 1393 method index: 1755
         switch(param1)
         {
            case LogEventLevel.INFO:
               return "INFO";
            case LogEventLevel.DEBUG:
               return "DEBUG";
            case LogEventLevel.ERROR:
               return "ERROR";
            case LogEventLevel.WARN:
               return "WARN";
            case LogEventLevel.FATAL:
               return "FATAL";
            case LogEventLevel.ALL:
               return "ALL";
            default:
               return "UNKNOWN";
         }
      }
      
      override public function clone() : Event
      {
         // method body index: 1395 method index: 1757
         return new LogEvent(this.message,this.level);
      }
   }
}

