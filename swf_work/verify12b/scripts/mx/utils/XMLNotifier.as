package mx.utils
{
   import flash.utils.Dictionary;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class XMLNotifier
   {
      
      private static var instance:XMLNotifier;
      
      // method body index: 1158 method index: 1304
      mx_internal static const VERSION:String = // method body index: 1158 method index: 1304
      "4.6.0.23201";
      
      public function XMLNotifier(param1:XMLNotifierSingleton)
      {
         // method body index: 1162 method index: 1308
         super();
      }
      
      public static function getInstance() : XMLNotifier
      {
         // method body index: 1159 method index: 1305
         if(!instance)
         {
            instance = new XMLNotifier(new XMLNotifierSingleton());
         }
         return instance;
      }
      
      mx_internal static function initializeXMLForNotification() : Function
      {
         // method body index: 1161 method index: 1307
         var notificationFunction:Function = function(param1:Object, param2:String, param3:Object, param4:Object, param5:Object):// method body index: 1160 method index: 1306
         void
         {
            // method body index: 1160 method index: 1306
            var _loc8_:Object = null;
            var _loc7_:Dictionary = arguments.callee.watched;
            if(_loc7_ != null)
            {
               for(_loc8_ in _loc7_)
               {
                  IXMLNotifiable(_loc8_).xmlNotification(param1,param2,param3,param4,param5);
               }
            }
         };
         return notificationFunction;
      }
      
      public function watchXML(param1:Object, param2:IXMLNotifiable, param3:String = null) : void
      {
         // method body index: 1163 method index: 1309
         var _loc4_:Object = null;
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc7_:Dictionary = null;
         if(param1 is XMLList && param1.length() > 1)
         {
            for each(_loc4_ in param1)
            {
               this.watchXML(_loc4_,param2,param3);
            }
         }
         else
         {
            _loc5_ = XML(param1);
            _loc6_ = _loc5_.notification();
            if(!(_loc6_ is Function))
            {
               _loc6_ = initializeXMLForNotification();
               _loc5_.setNotification(_loc6_ as Function);
               if(Boolean(param3) && _loc6_["uid"] == null)
               {
                  _loc6_["uid"] = param3;
               }
            }
            if(_loc6_["watched"] == undefined)
            {
               _loc6_["watched"] = _loc7_ = new Dictionary(true);
            }
            else
            {
               _loc7_ = _loc6_["watched"];
            }
            _loc7_[param2] = true;
         }
      }
      
      public function unwatchXML(param1:Object, param2:IXMLNotifiable) : void
      {
         // method body index: 1164 method index: 1310
         var _loc3_:Object = null;
         var _loc4_:XML = null;
         var _loc5_:Object = null;
         var _loc6_:Dictionary = null;
         if(param1 is XMLList && param1.length() > 1)
         {
            for each(_loc3_ in param1)
            {
               this.unwatchXML(_loc3_,param2);
            }
         }
         else
         {
            _loc4_ = XML(param1);
            _loc5_ = _loc4_.notification();
            if(!(_loc5_ is Function))
            {
               return;
            }
            if(_loc5_["watched"] != undefined)
            {
               _loc6_ = _loc5_["watched"];
               delete _loc6_[param2];
            }
         }
      }
   }
}

class XMLNotifierSingleton
{
   
   public function XMLNotifierSingleton()
   {
      // method body index: 1166 method index: 1312
      super();
   }
}
