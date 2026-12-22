package mx.core
{
   import flash.system.Capabilities;
   
   use namespace mx_internal;
   
   public class RuntimeDPIProvider
   {
      
      public function RuntimeDPIProvider()
      {
         // method body index: 1293 method index: 1500
         super();
      }
      
      mx_internal static function classifyDPI(param1:Number) : Number
      {
         // method body index: 1292 method index: 1499
         if(param1 < 200)
         {
            return DPIClassification.DPI_160;
         }
         if(param1 <= 280)
         {
            return DPIClassification.DPI_240;
         }
         return DPIClassification.DPI_320;
      }
      
      public function get runtimeDPI() : Number
      {
         // method body index: 1294 method index: 1501
         return classifyDPI(Capabilities.screenDPI);
      }
   }
}

