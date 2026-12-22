package Data
{
   import flash.geom.Matrix;
   
   public class LimbPose
   {
      
      public var limbPicIndex:int = 0;
      
      public var blurX:int = 0;
      
      public var blurY:int = 0;
      
      public var matrix:Matrix;
      
      public var j:Array = // method body index: 577 method index: 582
      new Array();
      
      public var rotation:int = 0;
      
      public var xScale:Number = 1;
      
      public var yScale:Number = 1;
      
      public var dpx:int = 0;
      
      public var dpy:int = 0;
      
      public function LimbPose()
      {
         // method body index: 577 method index: 582
         super();
      }
      
      public static function IsLowerBody(param1:int) : Boolean
      {
         // method body index: 575 method index: 580
         return !Limb.LimbIsUpperBody(param1);
      }
      
      public static function CopyLimbPose(param1:LimbPose, param2:LimbPose) : void
      {
         // method body index: 576 method index: 581
         param1.limbPicIndex = param2.limbPicIndex;
         param1.rotation = param2.rotation;
         param1.xScale = param2.xScale;
         param1.yScale = param2.yScale;
         param1.dpx = param2.dpx;
         param1.dpy = param2.dpy;
         param1.blurX = param2.blurX;
         param1.blurY = param2.blurY;
      }
   }
}

