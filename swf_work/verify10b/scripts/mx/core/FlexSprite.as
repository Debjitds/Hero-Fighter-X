package mx.core
{
   import flash.display.Sprite;
   import mx.utils.NameUtil;
   
   use namespace mx_internal;
   
   public class FlexSprite extends Sprite
   {
      
      // method body index: 3674 method index: 4145
      mx_internal static const VERSION:String = // method body index: 3674 method index: 4145
      "4.6.0.23201";
      
      public function FlexSprite()
      {
         // method body index: 3675 method index: 4146
         super();
         try
         {
            name = NameUtil.createUniqueName(this);
         }
         catch(e:Error)
         {
         }
      }
      
      override public function toString() : String
      {
         // method body index: 3676 method index: 4147
         return NameUtil.displayObjectToString(this);
      }
   }
}

