package mx.rpc.xml
{
   internal dynamic class ComplexString
   {
      
      public var value:String;
      
      public function ComplexString(param1:String)
      {
         // method body index: 1013 method index: 1130
         super();
         this.value = param1;
      }
      
      public function toString() : String
      {
         // method body index: 1014 method index: 1131
         return this.value;
      }
      
      public function valueOf() : Object
      {
         // method body index: 1015 method index: 1132
         return SimpleXMLDecoder.simpleType(this.value);
      }
   }
}

