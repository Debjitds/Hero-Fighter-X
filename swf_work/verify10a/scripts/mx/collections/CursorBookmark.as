package mx.collections
{
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class CursorBookmark
   {
      
      private static var _first:CursorBookmark;
      
      private static var _last:CursorBookmark;
      
      private static var _current:CursorBookmark;
      
      // method body index: 959 method index: 1033
      mx_internal static const VERSION:String = // method body index: 959 method index: 1033
      "4.6.0.23201";
      
      private var _value:Object;
      
      public function CursorBookmark(param1:Object)
      {
         // method body index: 963 method index: 1037
         super();
         this._value = param1;
      }
      
      public static function get FIRST() : CursorBookmark
      {
         // method body index: 960 method index: 1034
         if(!_first)
         {
            _first = new CursorBookmark("${F}");
         }
         return _first;
      }
      
      public static function get LAST() : CursorBookmark
      {
         // method body index: 961 method index: 1035
         if(!_last)
         {
            _last = new CursorBookmark("${L}");
         }
         return _last;
      }
      
      public static function get CURRENT() : CursorBookmark
      {
         // method body index: 962 method index: 1036
         if(!_current)
         {
            _current = new CursorBookmark("${C}");
         }
         return _current;
      }
      
      public function get value() : Object
      {
         // method body index: 964 method index: 1038
         return this._value;
      }
      
      public function getViewIndex() : int
      {
         // method body index: 965 method index: 1039
         return -1;
      }
   }
}

