package Data
{
   public class SpriteLimb
   {
      
      public var limbName:String = null;
      
      public var limb:Limb = null;
      
      public var xScale:Number = 1;
      
      public var yScale:Number = 1;
      
      public var limbNames:Array = // method body index: 583 method index: 588
      [];
      
      public var limbs:Array = // method body index: 583 method index: 588
      [];
      
      public var limbType:int = 0;
      
      public function SpriteLimb()
      {
         // method body index: 583 method index: 588
         super();
      }
      
      public function get limbTypeName() : String
      {
         // method body index: 584 method index: 589
         if(Global.nowSaving)
         {
            return null;
         }
         return Limb.TypeIDToTypeName(this.limbType);
      }
      
      public function set limbTypeName(param1:String) : void
      {
         // method body index: 585 method index: 590
      }
   }
}

