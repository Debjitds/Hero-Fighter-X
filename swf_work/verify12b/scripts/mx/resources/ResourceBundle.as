package mx.resources
{
   import flash.system.ApplicationDomain;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class ResourceBundle implements IResourceBundle
   {
      
      mx_internal static var locale:String;
      
      mx_internal static var backupApplicationDomain:ApplicationDomain;
      
      // method body index: 1774 method index: 2139
      mx_internal static const VERSION:String = // method body index: 1774 method index: 2139
      "4.6.0.23201";
      
      mx_internal var _bundleName:String;
      
      private var _content:Object = // method body index: 1776 method index: 2141
      {};
      
      mx_internal var _locale:String;
      
      public function ResourceBundle(param1:String = null, param2:String = null)
      {
         // method body index: 1776 method index: 2141
         super();
         this._locale = param1;
         this._bundleName = param2;
         this._content = this.getContent();
      }
      
      private static function getClassByName(param1:String, param2:ApplicationDomain) : Class
      {
         // method body index: 1775 method index: 2140
         var _loc3_:Class = null;
         if(param2.hasDefinition(param1))
         {
            _loc3_ = param2.getDefinition(param1) as Class;
         }
         return _loc3_;
      }
      
      public function get bundleName() : String
      {
         // method body index: 1777 method index: 2142
         return this._bundleName;
      }
      
      public function get content() : Object
      {
         // method body index: 1778 method index: 2143
         return this._content;
      }
      
      public function get locale() : String
      {
         // method body index: 1779 method index: 2144
         return this._locale;
      }
      
      protected function getContent() : Object
      {
         // method body index: 1780 method index: 2145
         return {};
      }
      
      private function _getObject(param1:String) : Object
      {
         // method body index: 1781 method index: 2146
         var _loc2_:Object = this.content[param1];
         if(!_loc2_)
         {
            throw new Error("Key " + param1 + " was not found in resource bundle " + this.bundleName);
         }
         return _loc2_;
      }
   }
}

