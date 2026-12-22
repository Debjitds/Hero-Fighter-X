package mx.rpc
{
   public class Fault extends Error
   {
      
      public var content:Object;
      
      public var rootCause:Object;
      
      protected var _faultCode:String;
      
      protected var _faultString:String;
      
      protected var _faultDetail:String;
      
      public function Fault(param1:String, param2:String, param3:String = null)
      {
         // method body index: 1636 method index: 1998
         super("faultCode:" + param1 + " faultString:\'" + param2 + "\' faultDetail:\'" + param3 + "\'");
         this._faultCode = param1;
         this._faultString = param2 ? param2 : "";
         this._faultDetail = param3;
      }
      
      public function get faultCode() : String
      {
         // method body index: 1637 method index: 1999
         return this._faultCode;
      }
      
      public function get faultDetail() : String
      {
         // method body index: 1638 method index: 2000
         return this._faultDetail;
      }
      
      public function get faultString() : String
      {
         // method body index: 1639 method index: 2001
         return this._faultString;
      }
      
      public function toString() : String
      {
         // method body index: 1640 method index: 2002
         var _loc1_:String = "[RPC Fault";
         _loc1_ += " faultString=\"" + this.faultString + "\"";
         _loc1_ += " faultCode=\"" + this.faultCode + "\"";
         return _loc1_ + (" faultDetail=\"" + this.faultDetail + "\"]");
      }
   }
}

