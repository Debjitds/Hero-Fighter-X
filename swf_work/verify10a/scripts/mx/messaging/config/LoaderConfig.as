package mx.messaging.config
{
   import flash.display.DisplayObject;
   import mx.core.mx_internal;
   import mx.utils.LoaderUtil;
   
   use namespace mx_internal;
   
   public class LoaderConfig
   {
      
      mx_internal static var _parameters:Object;
      
      mx_internal static var _swfVersion:uint;
      
      // method body index: 925 method index: 996
      mx_internal static const VERSION:String = // method body index: 925 method index: 996
      "4.6.0.23201";
      
      mx_internal static var _url:String = // method body index: 925 method index: 996
      null;
      
      public function LoaderConfig()
      {
         // method body index: 930 method index: 1001
         super();
      }
      
      public static function init(param1:DisplayObject) : void
      {
         // method body index: 926 method index: 997
         if(!_url)
         {
            _url = LoaderUtil.normalizeURL(param1.loaderInfo);
            _parameters = param1.loaderInfo.parameters;
            _swfVersion = param1.loaderInfo.swfVersion;
         }
      }
      
      public static function get parameters() : Object
      {
         // method body index: 927 method index: 998
         return _parameters;
      }
      
      public static function get swfVersion() : uint
      {
         // method body index: 928 method index: 999
         return _swfVersion;
      }
      
      public static function get url() : String
      {
         // method body index: 929 method index: 1000
         return _url;
      }
   }
}

