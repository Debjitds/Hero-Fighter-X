package Data
{
   import flash.net.ObjectEncoding;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.describeType;
   import mx.collections.ArrayCollection;
   
   public class AMF_util
   {
      
      private static var registeredClasses:ArrayCollection = new ArrayCollection();
      
      public function AMF_util()
      {
         super();
      }
      
      public static function RegisterClassAlias(param1:Class) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         if(!registeredClasses.contains(param1))
         {
            _loc2_ = describeType(param1);
            _loc3_ = _loc2_.@name.toString().replace(/::/,".");
            registerClassAlias(_loc3_,param1);
            registeredClasses.addItem(param1);
         }
      }
      
      public static function ObjectToAMFbytes(param1:Object, param2:Class) : ByteArray
      {
         RegisterClassAlias(param2);
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.objectEncoding = ObjectEncoding.AMF0;
         _loc3_.writeObject(param1);
         return _loc3_;
      }
      
      public static function AMFbytesToObject(param1:ByteArray, param2:Class) : *
      {
         RegisterClassAlias(param2);
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.objectEncoding = ObjectEncoding.AMF0;
         _loc3_.writeBytes(param1);
         _loc3_.position = 0;
         return _loc3_.readObject();
      }
      
      public static function Clone(param1:Object, param2:Class) : *
      {
         var _loc3_:ByteArray = AMF_util.ObjectToAMFbytes(param1,param2);
         return AMF_util.AMFbytesToObject(_loc3_,param2);
      }
   }
}

