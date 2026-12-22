package mx.core
{
   use namespace mx_internal;
   
   public class RSLData
   {
      
      // method body index: 1118 method index: 1235
      mx_internal static const VERSION:String = // method body index: 1118 method index: 1235
      "4.6.0.23201";
      
      private var _applicationDomainTarget:String;
      
      private var _digest:String;
      
      private var _hashType:String;
      
      private var _isSigned:Boolean;
      
      private var _moduleFactory:IFlexModuleFactory;
      
      private var _policyFileURL:String;
      
      private var _rslURL:String;
      
      private var _verifyDigest:Boolean;
      
      public function RSLData(param1:String = null, param2:String = null, param3:String = null, param4:String = null, param5:Boolean = false, param6:Boolean = false, param7:String = "default")
      {
         // method body index: 1119 method index: 1236
         super();
         this._rslURL = param1;
         this._policyFileURL = param2;
         this._digest = param3;
         this._hashType = param4;
         this._isSigned = param5;
         this._verifyDigest = param6;
         this._applicationDomainTarget = param7;
         this._moduleFactory = this.moduleFactory;
      }
      
      public function get applicationDomainTarget() : String
      {
         // method body index: 1120 method index: 1237
         return this._applicationDomainTarget;
      }
      
      public function get digest() : String
      {
         // method body index: 1121 method index: 1238
         return this._digest;
      }
      
      public function get hashType() : String
      {
         // method body index: 1122 method index: 1239
         return this._hashType;
      }
      
      public function get isSigned() : Boolean
      {
         // method body index: 1123 method index: 1240
         return this._isSigned;
      }
      
      public function get moduleFactory() : IFlexModuleFactory
      {
         // method body index: 1124 method index: 1241
         return this._moduleFactory;
      }
      
      public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         // method body index: 1125 method index: 1242
         this._moduleFactory = param1;
      }
      
      public function get policyFileURL() : String
      {
         // method body index: 1126 method index: 1243
         return this._policyFileURL;
      }
      
      public function get rslURL() : String
      {
         // method body index: 1127 method index: 1244
         return this._rslURL;
      }
      
      public function get verifyDigest() : Boolean
      {
         // method body index: 1128 method index: 1245
         return this._verifyDigest;
      }
   }
}

