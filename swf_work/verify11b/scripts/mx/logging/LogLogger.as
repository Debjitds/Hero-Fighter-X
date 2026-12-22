package mx.logging
{
   import flash.events.EventDispatcher;
   import mx.core.mx_internal;
   import mx.resources.IResourceManager;
   import mx.resources.ResourceManager;
   
   use namespace mx_internal;
   
   public class LogLogger extends EventDispatcher implements ILogger
   {
      
      // method body index: 2143 method index: 2606
      mx_internal static const VERSION:String = // method body index: 2143 method index: 2606
      "4.6.0.23201";
      
      private var resourceManager:IResourceManager = // method body index: 2144 method index: 2607
      ResourceManager.getInstance();
      
      private var _category:String;
      
      public function LogLogger(param1:String)
      {
         // method body index: 2144 method index: 2607
         super();
         this._category = param1;
      }
      
      public function get category() : String
      {
         // method body index: 2145 method index: 2608
         return this._category;
      }
      
      public function log(param1:int, param2:String, ... rest) : void
      {
         // method body index: 2146 method index: 2609
         var _loc4_:String = null;
         var _loc5_:int = 0;
         if(param1 < LogEventLevel.DEBUG)
         {
            _loc4_ = this.resourceManager.getString("logging","levelLimit");
            throw new ArgumentError(_loc4_);
         }
         if(hasEventListener(LogEvent.LOG))
         {
            _loc5_ = 0;
            while(_loc5_ < rest.length)
            {
               param2 = param2.replace(new RegExp("\\{" + _loc5_ + "\\}","g"),rest[_loc5_]);
               _loc5_++;
            }
            dispatchEvent(new LogEvent(param2,param1));
         }
      }
      
      public function debug(param1:String, ... rest) : void
      {
         // method body index: 2147 method index: 2610
         var _loc3_:int = 0;
         if(hasEventListener(LogEvent.LOG))
         {
            _loc3_ = 0;
            while(_loc3_ < rest.length)
            {
               param1 = param1.replace(new RegExp("\\{" + _loc3_ + "\\}","g"),rest[_loc3_]);
               _loc3_++;
            }
            dispatchEvent(new LogEvent(param1,LogEventLevel.DEBUG));
         }
      }
      
      public function error(param1:String, ... rest) : void
      {
         // method body index: 2148 method index: 2611
         var _loc3_:int = 0;
         if(hasEventListener(LogEvent.LOG))
         {
            _loc3_ = 0;
            while(_loc3_ < rest.length)
            {
               param1 = param1.replace(new RegExp("\\{" + _loc3_ + "\\}","g"),rest[_loc3_]);
               _loc3_++;
            }
            dispatchEvent(new LogEvent(param1,LogEventLevel.ERROR));
         }
      }
      
      public function fatal(param1:String, ... rest) : void
      {
         // method body index: 2149 method index: 2612
         var _loc3_:int = 0;
         if(hasEventListener(LogEvent.LOG))
         {
            _loc3_ = 0;
            while(_loc3_ < rest.length)
            {
               param1 = param1.replace(new RegExp("\\{" + _loc3_ + "\\}","g"),rest[_loc3_]);
               _loc3_++;
            }
            dispatchEvent(new LogEvent(param1,LogEventLevel.FATAL));
         }
      }
      
      public function info(param1:String, ... rest) : void
      {
         // method body index: 2150 method index: 2613
         var _loc3_:int = 0;
         if(hasEventListener(LogEvent.LOG))
         {
            _loc3_ = 0;
            while(_loc3_ < rest.length)
            {
               param1 = param1.replace(new RegExp("\\{" + _loc3_ + "\\}","g"),rest[_loc3_]);
               _loc3_++;
            }
            dispatchEvent(new LogEvent(param1,LogEventLevel.INFO));
         }
      }
      
      public function warn(param1:String, ... rest) : void
      {
         // method body index: 2151 method index: 2614
         var _loc3_:int = 0;
         if(hasEventListener(LogEvent.LOG))
         {
            _loc3_ = 0;
            while(_loc3_ < rest.length)
            {
               param1 = param1.replace(new RegExp("\\{" + _loc3_ + "\\}","g"),rest[_loc3_]);
               _loc3_++;
            }
            dispatchEvent(new LogEvent(param1,LogEventLevel.WARN));
         }
      }
   }
}

