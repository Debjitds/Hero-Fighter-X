package mx.logging.errors
{
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class InvalidCategoryError extends Error
   {
      
      // method body index: 1657 method index: 2019
      mx_internal static const VERSION:String = // method body index: 1657 method index: 2019
      "4.6.0.23201";
      
      public function InvalidCategoryError(param1:String)
      {
         // method body index: 1658 method index: 2020
         super(param1);
      }
      
      public function toString() : String
      {
         // method body index: 1659 method index: 2021
         return String(message);
      }
   }
}

