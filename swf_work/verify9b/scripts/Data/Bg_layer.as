package Data
{
   import Game.ObjI;
   
   public class Bg_layer
   {
      
      public var id:String;
      
      public var x:int;
      
      public var y:int;
      
      public var w:int;
      
      public var h:int;
      
      public var z:int = 0;
      
      public var ss:Number = 1;
      
      public var ssy:Number = 0;
      
      public var isItem:Boolean = false;
      
      public var manual:Boolean = false;
      
      public var itemObj:ObjI = null;
      
      public var xDiv:int;
      
      public var yDiv:int = 0;
      
      public var yCenter:int = 0;
      
      public var xEnd:int;
      
      public var xOffset:int;
      
      public var xRepeatNo:int = 0;
      
      public var cap:Bg_workspaceCap;
      
      public var groupId:String = "0";
      
      public function Bg_layer()
      {
         // method body index: 688 method index: 734
         super();
      }
   }
}

