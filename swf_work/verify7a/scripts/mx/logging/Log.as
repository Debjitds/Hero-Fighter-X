package mx.logging
{
   import mx.core.mx_internal;
   import mx.logging.errors.InvalidCategoryError;
   import mx.resources.IResourceManager;
   import mx.resources.ResourceManager;
   
   use namespace mx_internal;
   
   public class Log
   {
      
      private static var _loggers:Array;
      
      private static var _resourceManager:IResourceManager;
      
      // method body index: 845 method index: 916
      mx_internal static const VERSION:String = // method body index: 845 method index: 916
      "4.6.0.23201";
      
      private static var NONE:int = // method body index: 845 method index: 916
      int.MAX_VALUE;
      
      private static var _targetLevel:int = // method body index: 845 method index: 916
      NONE;
      
      private static var _targets:Array = // method body index: 845 method index: 916
      [];
      
      public function Log()
      {
         // method body index: 860 method index: 931
         super();
      }
      
      private static function get resourceManager() : IResourceManager
      {
         // method body index: 846 method index: 917
         if(!_resourceManager)
         {
            _resourceManager = ResourceManager.getInstance();
         }
         return _resourceManager;
      }
      
      public static function isFatal() : Boolean
      {
         // method body index: 847 method index: 918
         return _targetLevel <= LogEventLevel.FATAL ? true : false;
      }
      
      public static function isError() : Boolean
      {
         // method body index: 848 method index: 919
         return _targetLevel <= LogEventLevel.ERROR ? true : false;
      }
      
      public static function isWarn() : Boolean
      {
         // method body index: 849 method index: 920
         return _targetLevel <= LogEventLevel.WARN ? true : false;
      }
      
      public static function isInfo() : Boolean
      {
         // method body index: 850 method index: 921
         return _targetLevel <= LogEventLevel.INFO ? true : false;
      }
      
      public static function isDebug() : Boolean
      {
         // method body index: 851 method index: 922
         return _targetLevel <= LogEventLevel.DEBUG ? true : false;
      }
      
      public static function addTarget(param1:ILoggingTarget) : void
      {
         // method body index: 852 method index: 923
         var _loc2_:Array = null;
         var _loc3_:ILogger = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(param1)
         {
            _loc2_ = param1.filters;
            for(_loc4_ in _loggers)
            {
               if(categoryMatchInFilterList(_loc4_,_loc2_))
               {
                  param1.addLogger(ILogger(_loggers[_loc4_]));
               }
            }
            _targets.push(param1);
            if(_targetLevel == NONE)
            {
               _targetLevel = param1.level;
            }
            else if(param1.level < _targetLevel)
            {
               _targetLevel = param1.level;
            }
            return;
         }
         _loc5_ = resourceManager.getString("logging","invalidTarget");
         throw new ArgumentError(_loc5_);
      }
      
      public static function removeTarget(param1:ILoggingTarget) : void
      {
         // method body index: 853 method index: 924
         var _loc2_:Array = null;
         var _loc3_:ILogger = null;
         var _loc4_:String = null;
         var _loc5_:* = 0;
         var _loc6_:String = null;
         if(param1)
         {
            _loc2_ = param1.filters;
            for(_loc4_ in _loggers)
            {
               if(categoryMatchInFilterList(_loc4_,_loc2_))
               {
                  param1.removeLogger(ILogger(_loggers[_loc4_]));
               }
            }
            _loc5_ = 0;
            while(_loc5_ < _targets.length)
            {
               if(param1 == _targets[_loc5_])
               {
                  _targets.splice(_loc5_,1);
                  _loc5_--;
               }
               _loc5_++;
            }
            resetTargetLevel();
            return;
         }
         _loc6_ = resourceManager.getString("logging","invalidTarget");
         throw new ArgumentError(_loc6_);
      }
      
      public static function getLogger(param1:String) : ILogger
      {
         // method body index: 854 method index: 925
         var _loc3_:ILoggingTarget = null;
         checkCategory(param1);
         if(!_loggers)
         {
            _loggers = [];
         }
         var _loc2_:ILogger = _loggers[param1];
         if(_loc2_ == null)
         {
            _loc2_ = new LogLogger(param1);
            _loggers[param1] = _loc2_;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _targets.length)
         {
            _loc3_ = ILoggingTarget(_targets[_loc4_]);
            if(categoryMatchInFilterList(param1,_loc3_.filters))
            {
               _loc3_.addLogger(_loc2_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function flush() : void
      {
         // method body index: 855 method index: 926
         _loggers = [];
         _targets = [];
         _targetLevel = NONE;
      }
      
      public static function hasIllegalCharacters(param1:String) : Boolean
      {
         // method body index: 856 method index: 927
         return param1.search(/[\[\]\~\$\^\&\\(\)\{\}\+\?\/=`!@#%,:;'"<>\s]/) != -1;
      }
      
      private static function categoryMatchInFilterList(param1:String, param2:Array) : Boolean
      {
         // method body index: 857 method index: 928
         var _loc4_:String = null;
         var _loc3_:Boolean = false;
         var _loc5_:int = -1;
         var _loc6_:uint = 0;
         while(_loc6_ < param2.length)
         {
            _loc4_ = param2[_loc6_];
            _loc5_ = _loc4_.indexOf("*");
            if(_loc5_ == 0)
            {
               return true;
            }
            _loc5_ = param1.length;
            _loc5_ = _loc5_ < 0 ? (_loc5_) : int(_loc5_ - 1);
            if(param1.substring(0,_loc5_) == _loc4_.substring(0,_loc5_))
            {
               return true;
            }
            _loc6_++;
         }
         return false;
      }
      
      private static function checkCategory(param1:String) : void
      {
         // method body index: 858 method index: 929
         var _loc2_:String = null;
         if(param1 == null || param1.length == 0)
         {
            _loc2_ = resourceManager.getString("logging","invalidLen");
            throw new InvalidCategoryError(_loc2_);
         }
         if(hasIllegalCharacters(param1) || param1.indexOf("*") != -1)
         {
            _loc2_ = resourceManager.getString("logging","invalidChars");
            throw new InvalidCategoryError(_loc2_);
         }
      }
      
      private static function resetTargetLevel() : void
      {
         // method body index: 859 method index: 930
         var _loc1_:int = NONE;
         var _loc2_:int = 0;
         while(_loc2_ < _targets.length)
         {
            if(_loc1_ == NONE || _targets[_loc2_].level < _loc1_)
            {
               _loc1_ = int(_targets[_loc2_].level);
            }
            _loc2_++;
         }
         _targetLevel = _loc1_;
      }
   }
}

