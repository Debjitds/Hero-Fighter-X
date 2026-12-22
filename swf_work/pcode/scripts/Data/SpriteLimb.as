package Data
{
   public class SpriteLimb
   {
      
      public var limbName:String = null;
      
      public var limb:Limb = null;
      
      public var xScale:Number = 1;
      
      public var yScale:Number = 1;
      
      public var limbNames:Array = [];
      
      public var limbs:Array = [];
      
      public var limbType:int = 0;
      
      public function SpriteLimb()
      {
         super();
      }
      
      public function get limbTypeName() : String
      {
         if(Global.nowSaving)
         {
            return null;
         }
         return Limb.TypeIDToTypeName(this.limbType);
      }
      
      public function set limbTypeName(param1:String) : void
      {
      }
   }
}

