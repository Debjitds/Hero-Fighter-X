package Data
{
   public class Bg_layerGroup
   {
      
      public var id:String;
      
      public var x:int = 0;
      
      public var y:int = 0;
      
      public var w:int = 0;
      
      public var h:int = 0;
      
      public var layer:Array = new Array();
      
      public function Bg_layerGroup(param1:String = "")
      {
         super();
         this.id = param1;
      }
   }
}

