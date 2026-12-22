package Game
{
   import Data.*;
   import flash.display.*;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.*;
   
   public class ObjBg extends Obj
   {
      
      public static var tempbm:Bitmap;
      
      private static var matrixH:Matrix;
      
      // method body index: 1627 method index: 1989
      private static var matrix:Matrix = // method body index: 1627 method index: 1989
      new Matrix();
      
      private var loading:Boolean;
      
      private var drawZ:int = 0;
      
      private var bm:BitmapData;
      
      private var bmH:BitmapData;
      
      private var w:int;
      
      private var h:int;
      
      public function ObjBg(param1:String, param2:World, param3:BitmapData)
      {
         // method body index: 1628 method index: 1990
         super(param1,param2,null);
         this.bm = param3;
         type = Spt.OBJBG;
      }
      
      final override public function DrawCombinedOnStage() : void
      {
         // method body index: 1629 method index: 1991
         if(x > world.sclX2 || y > world.sclY2 || x + this.bm.width * 2 * G.bg_r < world.sclX || y + this.bm.height * 2 * G.bg_r < world.sclY)
         {
            return;
         }
         if(G.bm_i < G.bm_len)
         {
            tempbm = G.bm[G.bm_i] as Bitmap;
            tempbm.visible = true;
            tempbm.bitmapData = this.bm;
            tempbm.rotation = 0;
            matrix.identity();
            matrix.scale(2 * G.bg_r,2 * G.bg_r);
            matrix.translate(x - world.sclX,y - world.sclY);
            matrix.scale(world.scale,world.scale);
            tempbm.transform.matrix = matrix;
            tempbm.blendMode = BlendMode.NORMAL;
            tempbm = null;
            ++G.bm_i;
         }
      }
      
      override public function DrawH(param1:BitmapData) : void
      {
         // method body index: 1630 method index: 1992
         if(x > world.sclX2 || y > world.sclY2 || x + this.bm.width * 2 < world.sclX || y + this.bm.height * 2 < world.sclY)
         {
            return;
         }
         if(this.bmH == null)
         {
            matrixH.identity();
            matrixH.scale(0.5,0.5);
            if(this.bm.transparent)
            {
               this.bmH = new BitmapData(Math.ceil(this.bm.width / 2),Math.ceil(this.bm.height / 2),this.bm.transparent,0);
            }
            else
            {
               this.bmH = new BitmapData(Math.floor(this.bm.width / 2),Math.floor(this.bm.height / 2),this.bm.transparent,0);
            }
            this.bmH.draw(this.bm,matrixH,null,null,null,true);
         }
         if(2 * world.scale > 0.999 && 2 * world.scale < 1.001)
         {
            param1.copyPixels(this.bmH,new Rectangle(0,0,this.bmH.width,this.bmH.height),new Point((x - world.sclX) / 2 * world.scale,(y - world.sclY) / 2 * world.scale),null,null,true);
         }
         else
         {
            matrix.identity();
            matrix.scale(2,2);
            matrix.translate((x - world.sclX) / 2,(y - world.sclY) / 2);
            matrix.scale(world.scale,world.scale);
            param1.draw(this.bmH,matrix,null,null,null,false);
         }
      }
      
      override public function Draw(param1:BitmapData) : void
      {
         // method body index: 1631 method index: 1993
         if(x > world.sclX2 || y > world.sclY2 || x + this.bm.width * 2 < world.sclX || y + this.bm.height * 2 < world.sclY)
         {
            return;
         }
         matrix.identity();
         matrix.scale(2,2);
         matrix.translate(x - world.sclX,y - world.sclY);
         matrix.scale(world.scale,world.scale);
         param1.draw(this.bm,matrix,null,null,null,false);
      }
      
      override public function Run() : void
      {
         // method body index: 1632 method index: 1994
      }
      
      override public function ReleaseAll() : void
      {
         // method body index: 1633 method index: 1995
         this.bm = null;
         super.ReleaseAll();
      }
   }
}

